import '../entities/draft.dart';
import '../entities/lesson_config.dart';
import '../repositories/tts_repository.dart';
import '../../core/utils/audio_processor.dart';

/// Use case: Synthesize speech for every dialogue line in a lesson.
///
/// This is the domain entry-point for the TTS pipeline phase.
/// It validates inputs, delegates to [TtsRepository], and exposes
/// audio format constants for the downstream stitching Isolate.
class SynthesizeAudioUseCase {
  final TtsRepository _repository;

  const SynthesizeAudioUseCase(this._repository);

  // ── Audio format constants (consumed by AudioProcessor.stitchAndCalculate) ──

  int get sampleRate => _repository.sampleRate;
  int get bitDepth => _repository.bitDepth;
  int get channels => _repository.channels;

  // ────────────────────────────────────────────────────────────────────────────

  /// Synthesizes audio for all [lines] using the voices assigned
  /// based on [config.speakerNames].
  ///
  /// [onLineCompleted] — called after each line (completedCount, totalCount)
  ///   so the calling state layer can drive a granular progress indicator.
  ///
  /// Returns an ordered [List<AudioSegment>] ready for PCM stitching.
  Future<List<AudioSegment>> call({
    required List<DialogueLine> lines,
    required LessonConfig config,
    void Function(int completed, int total)? onLineCompleted,
  }) {
    if (lines.isEmpty) {
      throw Exception(
        'No dialogue lines to synthesize. '
        'Please write or generate a script first.',
      );
    }

    final speakableLines = lines
        .where((l) => l.text != null && l.text!.trim().isNotEmpty)
        .toList();

    if (speakableLines.isEmpty) {
      throw Exception(
        'All script lines are empty. '
        'Please ensure the script contains spoken text.',
      );
    }

    return _repository.synthesizeLines(
      lines: lines,
      config: config,
      onLineCompleted: onLineCompleted,
    );
  }
}
