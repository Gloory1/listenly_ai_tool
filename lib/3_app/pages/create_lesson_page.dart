import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/tts_voice_constants.dart';
import '../state/metadata_signals.dart';
import '../state/script_signals.dart';
import '../state/settings_signals.dart';
import '../../2_domain/entities/lesson_config.dart';
import '../widgets/common/app_widgets.dart';
import 'script_editor_page.dart';
import 'settings_page.dart';

class CreateLessonPage extends StatefulWidget {
  const CreateLessonPage({super.key});

  @override
  State<CreateLessonPage> createState() => _CreateLessonPageState();
}

class _CreateLessonPageState extends State<CreateLessonPage> {
  final _formKey = GlobalKey<FormState>();

  // Lesson parameter selections
  int? _selectedLanguageId;
  int? _selectedLevelId;
  int? _selectedGenreId;
  String? _selectedLessonType;
  String _selectedAudioFormat = 'wav';

  // Scenario free-text
  final _contextController = TextEditingController();
  final _globalEmotionController = TextEditingController();
  final _wordCountController = TextEditingController();

  // Creation mode
  bool _isManualMode = false;

  // Speaker configuration
  int _speakerCount = 2;
  final List<TextEditingController> _speakerNameControllers = [];
  final List<String?> _selectedVoices = [];

  @override
  void initState() {
    super.initState();
    _loadPersistedValues();
  }

  void _loadPersistedValues() {
    final config = settingsState.config.peek();
    _selectedLanguageId = config.lastLanguageId;
    _selectedLevelId = config.lastLevelId;
    _selectedGenreId = config.lastGenreId;
    _selectedLessonType = config.lastLessonType;
    _speakerCount = config.lastSpeakerCount ?? 2;
    _selectedAudioFormat = config.lastAudioFormat ?? 'wav';
    _globalEmotionController.text = config.lastGlobalEmotion ?? '';
    _wordCountController.text = config.lastWordCount?.toString() ?? '';
    _contextController.text = config.lastContext ?? '';
    _isManualMode = config.lastIsManualMode ?? false;

    _syncSpeakerControllers();

    if (config.lastSpeakerNames != null) {
      for (
        int i = 0;
        i < config.lastSpeakerNames!.length &&
            i < _speakerNameControllers.length;
        i++
      ) {
        _speakerNameControllers[i].text = config.lastSpeakerNames![i];
      }
    }

    if (config.lastSpeakerVoices != null) {
      for (
        int i = 0;
        i < config.lastSpeakerVoices!.length && i < _selectedVoices.length;
        i++
      ) {
        _selectedVoices[i] = config.lastSpeakerVoices![i];
      }
    }
  }

  @override
  void dispose() {
    _contextController.dispose();
    for (final c in _speakerNameControllers) {
      c.dispose();
    }
    super.dispose();
  }

  /// Ensures the speaker name controller list matches the current [_speakerCount].
  void _syncSpeakerControllers() {
    while (_speakerNameControllers.length < _speakerCount) {
      _speakerNameControllers.add(TextEditingController());
      _selectedVoices.add(
        TtsVoiceConstants
            .all[_selectedVoices.length % TtsVoiceConstants.all.length]
            .name,
      );
    }
    while (_speakerNameControllers.length > _speakerCount) {
      _speakerNameControllers.removeLast().dispose();
      _selectedVoices.removeLast();
    }
  }

  void _handleStartCreation() {
    if (!_formKey.currentState!.validate()) return;

    final metadata = metadataState.metadata.peek()!;

    // Resolve names from IDs
    final language = metadata.learningLanguages.firstWhere(
      (l) => l.id == _selectedLanguageId,
    );
    final level = metadata.levels.firstWhere((l) => l.id == _selectedLevelId);
    final genre = metadata.genres.firstWhere((g) => g.id == _selectedGenreId);

    // Build the speaker names list (trimmed)
    final speakers = _speakerNameControllers.map((c) => c.text.trim()).toList();

    final voices = _selectedVoices.whereType<String>().toList();

    // Persist last used values
    settingsState.updateLastUsed(
      languageId: _selectedLanguageId,
      levelId: _selectedLevelId,
      genreId: _selectedGenreId,
      lessonType: _selectedLessonType,
      speakerCount: _speakerCount,
      speakerNames: speakers,
      speakerVoices: voices,
      audioFormat: _selectedAudioFormat,
      globalEmotion: _globalEmotionController.text.trim(),
      wordCount: int.tryParse(_wordCountController.text),
      context: _contextController.text.trim(),
      isManualMode: _isManualMode,
    );
    settingsState.save();

    // Build the full LessonConfig domain entity
    final config = LessonConfig(
      targetLanguage: language.name,
      targetLanguageCode: language.code,
      difficultyLevel: level.name,
      genre: genre.name,
      lessonType: _selectedLessonType!,
      scenarioContext: _contextController.text.trim(),
      globalEmotion: _globalEmotionController.text.trim().isNotEmpty
          ? _globalEmotionController.text.trim()
          : null,
      targetWordCount: int.tryParse(_wordCountController.text),
      audioFormat: _selectedAudioFormat,
      speakerNames: speakers,
      speakerVoices: voices,
    );

    // Push config into the script state
    scriptState.setLessonConfig(config);

    // Navigate to the editor first so the user sees the loading state immediately
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ScriptEditorPage()),
    );

    // Then trigger async AI generation if not in manual mode
    if (!_isManualMode) {
      scriptState.generateScriptFromAi();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Lesson')),
      body: Watch((context) {
        final metadata = metadataState.metadata.value;
        final isLoading = metadataState.isLoading.value;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (metadata == null) {
          final error = metadataState.error.value;
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_off_rounded,
                    size: 64,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load lesson parameters',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    error?.message ??
                        'Please check your Supabase configuration in Settings.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => metadataState.init(),
                        child: const Text('Retry'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsPage(),
                          ),
                        ),
                        child: const Text('Go to Settings'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }

        // Sanitize selections against loaded metadata or set defaults
        if (_selectedLanguageId == null &&
            metadata.learningLanguages.isNotEmpty) {
          _selectedLanguageId = metadata.learningLanguages.first.id;
        } else if (_selectedLanguageId != null &&
            !metadata.learningLanguages.any(
              (l) => l.id == _selectedLanguageId,
            )) {
          _selectedLanguageId = null;
        }

        if (_selectedLevelId == null && metadata.levels.isNotEmpty) {
          _selectedLevelId = metadata.levels.first.id;
        } else if (_selectedLevelId != null &&
            !metadata.levels.any((l) => l.id == _selectedLevelId)) {
          _selectedLevelId = null;
        }

        if (_selectedGenreId == null && metadata.genres.isNotEmpty) {
          _selectedGenreId = metadata.genres.first.id;
        } else if (_selectedGenreId != null &&
            !metadata.genres.any((g) => g.id == _selectedGenreId)) {
          _selectedGenreId = null;
        }

        if (_selectedLessonType == null && metadata.lessonTypes.isNotEmpty) {
          _selectedLessonType = metadata.lessonTypes.first;
        } else if (_selectedLessonType != null &&
            !metadata.lessonTypes.contains(_selectedLessonType)) {
          _selectedLessonType = null;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Section 1: Lesson Parameters ───────────────────────────
                const AppSectionTitle('Lesson Parameters'),
                const SizedBox(height: 16),

                DropdownButtonFormField<int>(
                  initialValue: _selectedLanguageId,
                  decoration: InputDecoration(
                    labelText: 'Target Language',
                    hintText: metadata.learningLanguages.isEmpty
                        ? 'No languages available'
                        : null,
                  ),
                  items: metadata.learningLanguages.map((lang) {
                    return DropdownMenuItem(
                      value: lang.id,
                      child: Text(lang.name),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() {
                      _selectedLanguageId = val;
                    });
                  },
                  validator: (v) => v == null ? 'Required' : null,
                ),
                const SizedBox(height: 16),

                Row(
                  children: [

                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<int>(
                        initialValue: _selectedGenreId,
                        decoration: InputDecoration(
                          labelText: 'Genre',
                          hintText: metadata.genres.isEmpty ? 'Empty' : null,
                        ),
                        items: metadata.genres.map((g) {
                          return DropdownMenuItem(
                            value: g.id,
                            child: Text(g.name),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            setState(() => _selectedGenreId = val),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedLessonType,
                        decoration: InputDecoration(
                          labelText: 'Lesson Type',
                          hintText: metadata.lessonTypes.isEmpty
                              ? 'No types available'
                              : null,
                        ),
                        items: metadata.lessonTypes.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            setState(() => _selectedLessonType = val),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),                    const SizedBox(width: 16),

                    Expanded(
                      flex: 1,
                      child: DropdownButtonFormField<int>(
                        initialValue: _selectedLevelId,
                        decoration: InputDecoration(
                          labelText: 'Difficulty Level',
                          hintText: metadata.levels.isEmpty ? 'Empty' : null,
                        ),
                        items: metadata.levels.map((lvl) {
                          return DropdownMenuItem(
                            value: lvl.id,
                            child: Text(lvl.name),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            setState(() => _selectedLevelId = val),
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                    ),
                  ],
                ),

                // Audio Format Selector
                const SizedBox(height: 32),

                // ── Section 2: Speakers ────────────────────────────────────
                const AppSectionTitle('Speakers'),
                const SizedBox(height: 8),
                const AppInfoText(
                  'Give names to your speakers and choose their voices. '
                  'Gemini uses these names to write the dialogue, and the voices will be used for the final audio.',
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text(
                      'Number of Speakers:',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 16),
                    _CountStepper(
                      value: _speakerCount,
                      min: 1,
                      max: 5,
                      onChanged: (val) {
                        setState(() {
                          _speakerCount = val;
                          _syncSpeakerControllers();
                        });
                      },
                    ),
                    const SizedBox(width: 16),
                    ChoiceChip(
                      label: const Text('WAV (High Quality)'),
                      selected: _selectedAudioFormat == 'wav',
                      onSelected: (val) =>
                          setState(() => _selectedAudioFormat = 'wav'),
                    ),
                    const SizedBox(width: 12),
                    ChoiceChip(
                      label: const Text('MP3 (Compressed)'),
                      selected: _selectedAudioFormat == 'mp3',
                      onSelected: (val) =>
                          setState(() => _selectedAudioFormat = 'mp3'),
                    ),
                  ],
                ),
                // Speaker count stepper
                Row(children: []),
                const SizedBox(height: 16),

                // Dynamic speaker name fields
                ...List.generate(_speakerCount, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            controller: _speakerNameControllers[i],
                            decoration: InputDecoration(
                              labelText: 'Speaker ${i + 1} Name',
                              prefixIcon: const Icon(Icons.person_outline),
                            ),
                            textCapitalization: TextCapitalization.words,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Required'
                                : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedVoices[i],
                            decoration: const InputDecoration(
                              labelText: 'Voice',
                            ),
                            items: TtsVoiceConstants.all.map((voice) {
                              return DropdownMenuItem(
                                value: voice.name,
                                child: Row(
                                  children: [
                                    Icon(
                                      voice.isMale ? Icons.male : Icons.female,
                                      size: 14,
                                      color: voice.isMale
                                          ? Colors.blue
                                          : Colors.pink,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(voice.name),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setState(() => _selectedVoices[i] = val);
                            },
                            validator: (v) => v == null ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 32),

                // ── Section 3: Creation Mode ───────────────────────────────
                Row(
                  children: [
                    const AppSectionTitle('Creation Method'),
                    const Spacer(),
                    const Text(
                      'Manual',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    Switch(
                      value: !_isManualMode,
                      activeThumbColor: AppTheme.secondaryColor,
                      onChanged: (val) => setState(() => _isManualMode = !val),
                    ),
                    const Text(
                      'AI Gemini',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (!_isManualMode) ...[
                  const AppInfoText(
                    'Describe the scenario in detail. Gemini will write a professional script for you.',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _globalEmotionController,
                          decoration: const InputDecoration(
                            labelText: 'Global Emotion',
                            hintText: 'e.g. calm, friendly',
                            prefixIcon: Icon(
                              Icons.face_retouching_natural_rounded,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _wordCountController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Word Count',
                            hintText: 'e.g. 150',
                            prefixIcon: Icon(Icons.abc_rounded),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _contextController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText:
                          'e.g. Two colleagues discussing a project deadline at the office...',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(10),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.edit_note_rounded, color: Colors.amber),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'You will write the script yourself in the next step. We will still use the speaker names and voices you selected above.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _handleStartCreation,
                    icon: Icon(
                      _isManualMode ? Icons.edit_document : Icons.auto_awesome,
                    ),
                    label: Text(
                      _isManualMode
                          ? 'Write Script Manually'
                          : 'Generate Script with Gemini',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isManualMode
                          ? Colors.blueGrey.shade700
                          : AppTheme.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      }),
    );
  }
}

/// A simple +/- stepper widget for selecting speaker count.
class _CountStepper extends StatelessWidget {
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  const _CountStepper({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_circle_outline),
          color: Colors.white,
        ),
        Container(
          width: 36,
          alignment: Alignment.center,
          child: Text(
            '$value',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        IconButton(
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add_circle_outline),
          color: Colors.white,
        ),
      ],
    );
  }
}
