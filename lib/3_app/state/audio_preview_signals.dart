import 'dart:async';
import 'dart:io';
import 'package:just_audio/just_audio.dart';
import 'package:listenly_ai_tool/2_domain/entities/draft.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/utils/audio_processor.dart';
import '../../core/error/error_handler.dart';
import '../../core/di/service_locator.dart';
import '../../2_domain/repositories/draft_repository.dart';
import '../utils/srt_parser.dart';
import '../state/script_signals.dart';
import 'upload_service.dart';

class AudioPreviewState {
  AudioPlayer? _player;
  final _draftRepository = sl<DraftRepository>();

  // ── Reactive signals ──────────────────────────────────────────────────────
  final isInitializing = signal<bool>(false);
  final isPlaying = signal<bool>(false);
  final position = signal<Duration>(Duration.zero);
  final totalDuration = signal<Duration>(Duration.zero);
  final currentEntry = signal<SrtEntry?>(null);
  final currentEntryIndex = signal<int>(-1);
  final initError = signal<String?>(null);
  final isFinished = signal<bool>(false);

  // ── Private state ─────────────────────────────────────────────────────────
  List<SrtEntry> _entries = [];
  final List<StreamSubscription> _subscriptions = [];
  String? _tempFilePath;

  List<SrtEntry> get entries => List.unmodifiable(_entries);

  Future<void> init(AudioProcessingResult result) async {
    isInitializing.value = true;
    isFinished.value = false;
    initError.value = null;

    await disposePlayer();
    _player = AudioPlayer();
    _entries = [];

    try {
      _entries = SrtParser.parse(result.srtContent);

      final tempDir = await getTemporaryDirectory();
      _tempFilePath =
          '${tempDir.path}/listenly_preview_${DateTime.now().millisecondsSinceEpoch}.wav';
      await File(_tempFilePath!).writeAsBytes(result.finalWav);

      await _player!.setAudioSource(AudioSource.uri(Uri.file(_tempFilePath!)));

      _subscriptions.add(
        _player!.playerStateStream.listen((state) {
          isPlaying.value = state.playing;
        }),
      );

      _subscriptions.add(
        _player!.positionStream.listen((pos) {
          position.value = pos;
          final entry = SrtParser.findActiveEntry(_entries, pos);
          currentEntry.value = entry;
          currentEntryIndex.value = entry != null
              ? (entry.index - 1)
              : currentEntryIndex.peek();
        }),
      );

      _subscriptions.add(
        _player!.durationStream.listen((dur) {
          if (dur != null) totalDuration.value = dur;
        }),
      );
    } catch (e) {
      initError.value = ErrorHandler.handle(e).message;
    } finally {
      isInitializing.value = false;
    }
  }

  Future<void> togglePlay() async {
    if (_player == null) return;
    _player!.playing ? await _player!.pause() : await _player!.play();
  }

  Future<void> seekTo(Duration pos) async => _player?.seek(pos);

  Future<void> rewind5s() async {
    final p = position.peek();
    await seekTo(
      p < const Duration(seconds: 5)
          ? Duration.zero
          : p - const Duration(seconds: 5),
    );
  }

  Future<void> fastForward5s() async {
    final p = position.peek();
    final d = totalDuration.peek();
    await seekTo(
      p + const Duration(seconds: 5) > d ? d : p + const Duration(seconds: 5),
    );
  }

  Future<void> finishAndUpload() async {
    isFinished.value = true;
    isPlaying.value = false;
    _player?.pause();

    // Ensure it's saved as draft first to get a valid ID and local file
    final draftId = await scriptState.saveAsDraft(isSilent: true);
    final draft = await _draftRepository.getDraft(draftId);
    
    if (draft != null) {
      uploadService.startUpload(draft);
    }
  }

  Future<void> finishAndSaveOnly() async {
    isFinished.value = true;
    isPlaying.value = false;
    _player?.pause();
    await scriptState.saveAsDraft();
  }

  Future<void> disposePlayer() async {
    for (final sub in _subscriptions) {
      await sub.cancel();
    }
    _subscriptions.clear();

    await _player?.stop();
    await _player?.dispose();
    _player = null;

    if (_tempFilePath != null) {
      final f = File(_tempFilePath!);
      if (await f.exists()) await f.delete();
      _tempFilePath = null;
    }

    isPlaying.value = false;
    position.value = Duration.zero;
    totalDuration.value = Duration.zero;
    currentEntry.value = null;
    currentEntryIndex.value = -1;
  }
}

final audioPreviewState = AudioPreviewState();
