import 'dart:io';
import 'package:listenly_ai_tool/3_app/state/upload_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../2_domain/entities/draft.dart';
import '../../2_domain/entities/generation_status.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../../2_domain/entities/upload_log.dart';
import '../../2_domain/usecases/generate_script_usecase.dart';
import '../../2_domain/usecases/synthesize_audio_usecase.dart';
import '../../core/utils/audio_processor.dart';
import '../../core/utils/tts_voice_constants.dart';
import '../utils/script_parser.dart';
import '../../core/error/error_handler.dart';
import '../../core/di/service_locator.dart';
import '../../2_domain/repositories/draft_repository.dart';
import 'dashboard_signals.dart';

class ScriptState {
  final _draftRepository = sl<DraftRepository>();
  final _generateScriptUseCase = sl<GenerateScriptUseCase>();
  final _synthesizeAudioUseCase = sl<SynthesizeAudioUseCase>();

  // ── Script editor state ───────────────────────────────────────────────────
  final currentDraftId = signal<int?>(null);
  final rawText = signal<String>('');
  final title = signal<String>('New Lesson');
  final subtitle = signal<String>('');
  final targetLanguage = signal<String>('English');

  // ── Current lesson configuration (set from CreateLessonPage) ─────────────
  final lessonConfig = signal<LessonConfig?>(null);

  // ── Generation pipeline status ────────────────────────────────────────────
  final generationStatus = signal<GenerationStatus?>(null);
  final isGeneratingScript = signal<bool>(false);

  // ── The generated audio result — set after Isolate stitching ─────────────
  final audioResult = signal<AudioProcessingResult?>(null);

  void updateText(String text) {
    rawText.value = text;
  }

  List<DialogueLine> getParsedLines() {
    return ScriptParser.parse(rawText.value);
  }

  Future<void> loadDraft(Draft draft) async {
    currentDraftId.value = draft.id;
    title.value = draft.title;
    // Assuming you might want to store subtitle in draft entity later
    // subtitle.value = draft.subtitle ?? '';
    targetLanguage.value = draft.targetLanguage;
    rawText.value = ScriptParser.toRawText(draft.script);
    
    lessonConfig.value = LessonConfig(
      targetLanguage: draft.targetLanguage,
      targetLanguageCode: draft.targetLanguageCode,
      difficultyLevel: draft.difficultyLevel,
      genre: draft.genre,
      lessonType: draft.lessonType,
      scenarioContext: draft.scenarioContext,
      speakerNames: draft.speakerNames,
      speakerVoices: draft.speakerVoices,
    );

    if (draft.localWavPath != null && draft.srtContent != null) {
      final audioFile = File(draft.localWavPath!);
      if (await audioFile.exists()) {
        audioResult.value = AudioProcessingResult(
          finalWav: await audioFile.readAsBytes(),
          srtContent: draft.srtContent!,
        );
      }
    } else {
      audioResult.value = null;
    }
  }

  void setLessonConfig(LessonConfig config) {
    currentDraftId.value = null;
    lessonConfig.value = config;
    targetLanguage.value = config.targetLanguage;
    title.value = '${config.genre} — ${config.targetLanguage}';
    subtitle.value = ''; // Reset subtitle for new lesson
    audioResult.value = null;
    rawText.value = '';
  }

  Future<void> generateScriptFromAi() async {
    final config = lessonConfig.peek();
    if (config == null) {
      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.error,
        detail: 'No lesson configuration found.',
      );
      return;
    }

    isGeneratingScript.value = true;
    generationStatus.value = const GenerationStatus(
      currentStep: GenerationStepType.scripting,
      detail: 'Connecting to Vertex AI Gemini...',
    );

    try {
      final scriptText = await _generateScriptUseCase(config);

      // Add log for AI generation
      uploadService.addGeneralLog(
        title: title.peek(),
        message: 'AI Script generation started...',
      );

      // Extract Title and Subtitle if present
      final titleMatch =
          RegExp(r'^Title:\s*(.+)$', multiLine: true).firstMatch(scriptText);
      final subtitleMatch =
          RegExp(r'^Subtitle:\s*(.+)$', multiLine: true).firstMatch(scriptText);

      if (titleMatch != null) {
        title.value = titleMatch.group(1)!.trim();
      }
      if (subtitleMatch != null) {
        subtitle.value = subtitleMatch.group(1)!.trim();
      }

      // Remove the Title/Subtitle lines from the raw text body
      var cleanText = scriptText
          .replaceAll(RegExp(r'^Title:.*$', multiLine: true), '')
          .replaceAll(RegExp(r'^Subtitle:.*$', multiLine: true), '')
          .trim();

      rawText.value = cleanText;

      uploadService.addGeneralLog(
        title: title.peek(),
        message: 'AI Script generated successfully!',
        status: UploadLogStatus.success,
      );

      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.success,
        detail:
            'Script generated! Review it and click "Approve & Generate Audio".',
      );
    } catch (e) {
      final failure = ErrorHandler.handle(e);
      generationStatus.value = GenerationStatus(
        currentStep: GenerationStepType.error,
        detail: failure.message,
      );
    } finally {
      isGeneratingScript.value = false;
    }
  }

  Future<void> startAudioGeneration() async {
    final config = lessonConfig.peek();
    if (config == null) {
      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.error,
        detail: 'No lesson configuration found.',
      );
      return;
    }

    try {
      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.voiceMapping,
        detail: 'Assigning Gemini voices to each speaker...',
      );

      final lines = getParsedLines();
      if (lines.isEmpty) {
        throw Exception('Script is empty or has no valid dialogue lines.');
      }

      final voiceAssignments = _buildVoiceAssignmentDetail(config);

      generationStatus.value = GenerationStatus(
        currentStep: GenerationStepType.voiceMapping,
        detail: voiceAssignments,
        progress: 0.0,
      );

      await Future.delayed(const Duration(milliseconds: 600));

      final speakableCount = lines
          .where((l) => l.text != null && l.text!.trim().isNotEmpty)
          .length;

      generationStatus.value = GenerationStatus(
        currentStep: GenerationStepType.audioProcessing,
        detail: 'Synthesizing speech (0 / $speakableCount lines)...',
        progress: 0.0,
      );

      final segments = await _synthesizeAudioUseCase(
        lines: lines,
        config: config,
        onLineCompleted: (completed, total) {
          generationStatus.value = GenerationStatus(
            currentStep: GenerationStepType.audioProcessing,
            detail: 'Synthesizing speech ($completed / $total lines)...',
            progress: completed / total,
          );
        },
      );

      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.audioProcessing,
        detail: 'Stitching PCM audio and calculating SRT timestamps...',
        progress: 1.0,
      );

      final result = await AudioProcessor.stitchAndCalculate(
        segments,
        _synthesizeAudioUseCase.sampleRate,
        _synthesizeAudioUseCase.bitDepth,
        _synthesizeAudioUseCase.channels,
      );

      audioResult.value = result;

      // ── Step 4: Isar Auto-Save — Save temporary files ───────────────────
      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.publishing,
        detail: 'Auto-saving draft to local database...',
      );

      final draftId = await saveAsDraft(isSilent: false);
      currentDraftId.value = draftId;

      generationStatus.value = const GenerationStatus(
        currentStep: GenerationStepType.success,
        detail: 'Audio generated and saved! Tap "View Lesson" to preview.',
      );
    } catch (e) {
      final failure = ErrorHandler.handle(e);
      generationStatus.value = GenerationStatus(
        currentStep: GenerationStepType.error,
        detail: failure.message,
      );
    }
  }

  Future<int> saveAsDraft({bool isSilent = false}) async {
    final config = lessonConfig.peek();
    final result = audioResult.peek();
    final lines = getParsedLines();

    String? localWavPath;
    if (result != null) {
      final docDir = await getApplicationDocumentsDirectory();
      final draftDir = Directory('${docDir.path}/drafts');
      if (!await draftDir.exists()) await draftDir.create(recursive: true);
      
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final ext = config?.audioFormat ?? 'wav';
      localWavPath = '${draftDir.path}/lesson_$timestamp.$ext';
      await File(localWavPath).writeAsBytes(result.finalWav);
    }

    final draft = Draft(
      id: currentDraftId.value ?? 0,
      title: title.value,
      targetLanguage: config?.targetLanguage ?? targetLanguage.value,
      targetLanguageCode: config?.targetLanguageCode ?? '',
      difficultyLevel: config?.difficultyLevel ?? '',
      genre: config?.genre ?? '',
      lessonType: config?.lessonType ?? '',
      scenarioContext: config?.scenarioContext ?? '',
      speakerNames: config?.speakerNames ?? [],
      speakerVoices: config?.speakerVoices ?? [],
      script: lines,
      srtContent: result?.srtContent,
      localWavPath: localWavPath,
      createdAt: DateTime.now(),
      status: result != null ? DraftStatus.audioGenerated : DraftStatus.draft,
    );

    final id = await _draftRepository.saveDraft(draft);
    currentDraftId.value = id; // Update to ensure subsequent saves use the same ID

    if (!isSilent) {
      dashboardState.fetchDrafts();
    }
    return id;
  }

  Future<Draft?> getDraft(int id) async {
    return await _draftRepository.getDraft(id);
  }

  String _buildVoiceAssignmentDetail(LessonConfig config) {
    final assignments = config.speakerNames.asMap().entries.map((entry) {
      final voice =
          TtsVoiceConstants.all[entry.key % TtsVoiceConstants.all.length];
      return '${entry.value} → $voice';
    }).join(' • ');
    return assignments;
  }

  void clearStatus() {
    generationStatus.value = null;
  }
}

final scriptState = ScriptState();
