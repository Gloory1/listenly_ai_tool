import 'dart:typed_data';
import '../entities/draft.dart';
import '../entities/lesson_config.dart';
import '../../core/utils/audio_processor.dart';

/// Abstract contract for the TTS repository.
/// The domain layer calls this to get PCM audio for each dialogue line;
/// it never depends on the concrete Google/Gemini TTS implementation.
abstract class TtsRepository {
  /// Synthesizes audio for every [DialogueLine] in the list.
  ///
  /// [lines] — the parsed dialogue to synthesize.
  /// [config] — the lesson config providing language + speaker names for voice assignment.
  /// [onLineCompleted] — optional callback fired after each line completes,
  ///   carrying (completedCount, totalCount) for progress bar updates in the UI.
  ///
  /// Returns an ordered list of [AudioSegment] objects, one per dialogue line,
  /// with raw PCM bytes and speaker metadata attached.
  Future<List<AudioSegment>> synthesizeLines({
    required List<DialogueLine> lines,
    required LessonConfig config,
    void Function(int completed, int total)? onLineCompleted,
  });

  /// Returns the sample rate (Hz) used by this TTS source.
  int get sampleRate;

  /// Returns the bit depth used by this TTS source.
  int get bitDepth;

  /// Returns the channel count used by this TTS source.
  int get channels;
}
