import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../state/audio_preview_signals.dart';
import '../state/script_signals.dart';
import '../utils/srt_parser.dart';
import '../../core/theme/app_theme.dart';

class AudioPreviewPage extends StatefulWidget {
  const AudioPreviewPage({super.key});

  @override
  State<AudioPreviewPage> createState() => _AudioPreviewPageState();
}

class _AudioPreviewPageState extends State<AudioPreviewPage> {
  final ScrollController _subtitleScroll = ScrollController();

  @override
  void initState() {
    super.initState();

    final result = scriptState.audioResult.peek();
    if (result != null) {
      audioPreviewState.init(result);
    }
  }

  @override
  void dispose() {
    _subtitleScroll.dispose();
    audioPreviewState.disposePlayer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Watch((context) {
      final isFinished = audioPreviewState.isFinished.value;

      if (isFinished) {
        return _SuccessScreen(onGoHome: () => Navigator.popUntil(context, (r) => r.isFirst));
      }

      return Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        appBar: _buildAppBar(context),
        body: Watch((context) {
          final isInit = audioPreviewState.isInitializing.value;
          final error = audioPreviewState.initError.value;

          if (isInit) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.white),
                  SizedBox(height: 16),
                  Text('Loading audio...', style: TextStyle(color: Colors.white54)),
                ],
              ),
            );
          }

          if (error != null) {
             return Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.redAccent, size: 64),
                    const SizedBox(height: 20),
                    const Text('Could not load audio player', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(error, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 13)),
                    const SizedBox(height: 28),
                    ElevatedButton(
                      onPressed: () {
                        final result = scriptState.audioResult.peek();
                        if (result != null) audioPreviewState.init(result);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          return Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.42,
                child: _SubtitleList(
                  entries: audioPreviewState.entries,
                  scrollController: _subtitleScroll,
                ),
              ),
              Container(width: 1, color: Colors.white10),
              Expanded(child: _PlayerPanel()),
            ],
          );
        }),
      );
    });
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF0F172A),
      foregroundColor: Colors.white,
      elevation: 0,
      title: Watch((c) => Text(
            scriptState.title.value,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
          )),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: ElevatedButton.icon(
            onPressed: () => _showFinishOptions(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.secondaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            icon: const Icon(Icons.check_circle_outline, size: 18),
            label: const Text('Finish Lesson'),
          ),
        ),
      ],
    );
  }

  void _showFinishOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Finish Lesson',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose how you want to save this lesson.',
              style: TextStyle(color: Colors.white54, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                audioPreviewState.finishAndSaveOnly();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withAlpha(12),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
                side: const BorderSide(color: Colors.white12),
              ),
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save as Draft'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                audioPreviewState.finishAndUpload();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
              icon: const Icon(Icons.cloud_upload_outlined),
              label: const Text('Upload to Cloud Now'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _SubtitleList extends StatelessWidget {
  final List<SrtEntry> entries;
  final ScrollController scrollController;

  const _SubtitleList({required this.entries, required this.scrollController});

  static const List<Color> _speakerColors = [
    Color(0xFF818CF8), Color(0xFF34D399), Color(0xFFFBBF24), Color(0xFFF472B6), Color(0xFF60A5FA),
  ];

  Color _colorForSpeaker(String? name, List<SrtEntry> all) {
    if (name == null) return Colors.white70;
    final speakers = all.map((e) => e.speakerName).whereType<String>().toSet().toList();
    final idx = speakers.indexOf(name);
    return _speakerColors[idx % _speakerColors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F172A),
      child: Watch((context) {
        final currentIdx = audioPreviewState.currentEntryIndex.value;
        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(vertical: 12),
          itemCount: entries.length,
          itemBuilder: (context, i) {
            final entry = entries[i];
            final isCurrent = i == currentIdx;
            final speakerColor = _colorForSpeaker(entry.speakerName, entries);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              decoration: BoxDecoration(
                color: isCurrent ? const Color(0xFF1E3A5F) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: isCurrent ? Border.all(color: const Color(0xFF3B82F6), width: 1) : null,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (entry.speakerName != null)
                      Text(entry.speakerName!, style: TextStyle(color: speakerColor, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    const SizedBox(height: 2),
                    Text(
                      entry.spokenText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: isCurrent ? Colors.white : Colors.white38,
                        fontSize: isCurrent ? 14 : 13,
                        fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

class _PlayerPanel extends StatelessWidget {
  const _PlayerPanel();

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111827),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withAlpha(38),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.primaryColor.withAlpha(76)),
            ),
            child: const Icon(Icons.headphones_rounded, size: 48, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 24),
          Watch((c) => Text(scriptState.title.value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
          const SizedBox(height: 8),
          Watch((c) => Text(scriptState.targetLanguage.value, style: const TextStyle(color: Colors.white38, fontSize: 14))),
          const SizedBox(height: 40),
          Watch((c) {
            final entry = audioPreviewState.currentEntry.value;
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: entry != null
                  ? Container(
                      key: ValueKey(entry.index),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      decoration: BoxDecoration(color: Colors.white.withAlpha(12), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
                      child: Column(
                        children: [
                          if (entry.speakerName != null)
                            Text(entry.speakerName!, style: const TextStyle(color: Color(0xFF818CF8), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.8)),
                          const SizedBox(height: 6),
                          Text(entry.spokenText, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500, height: 1.5)),
                        ],
                      ),
                    )
                  : const SizedBox(height: 70),
            );
          }),
          const SizedBox(height: 32),
          Watch((c) {
            final pos = audioPreviewState.position.value;
            final dur = audioPreviewState.totalDuration.value;
            final sliderMax = dur.inMilliseconds.toDouble();
            final sliderVal = pos.inMilliseconds.toDouble().clamp(0.0, sliderMax == 0 ? 1.0 : sliderMax);

            return Column(
              children: [
                SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                    activeTrackColor: AppTheme.primaryColor,
                    inactiveTrackColor: Colors.white12,
                    thumbColor: Colors.white,
                  ),
                  child: Slider(
                    value: sliderVal,
                    min: 0,
                    max: sliderMax == 0 ? 1.0 : sliderMax,
                    onChanged: (val) => audioPreviewState.seekTo(Duration(milliseconds: val.toInt())),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatDuration(pos), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                      Text(_formatDuration(dur), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 24),
          Watch((c) {
            final isPlaying = audioPreviewState.isPlaying.value;
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.replay_5_rounded, color: Colors.white60, size: 28), onPressed: audioPreviewState.rewind5s),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: audioPreviewState.togglePlay,
                  child: Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppTheme.primaryColor.withAlpha(102), blurRadius: 20, spreadRadius: 2)]),
                    child: Icon(isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 34),
                  ),
                ),
                const SizedBox(width: 20),
                IconButton(icon: const Icon(Icons.forward_5_rounded, color: Colors.white60, size: 28), onPressed: audioPreviewState.fastForward5s),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _SuccessScreen extends StatelessWidget {
  final VoidCallback onGoHome;
  const _SuccessScreen({required this.onGoHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100, height: 100,
              decoration: BoxDecoration(color: AppTheme.secondaryColor.withAlpha(38), shape: BoxShape.circle),
              child: const Icon(Icons.check_circle_rounded, color: AppTheme.secondaryColor, size: 64),
            ),
            const SizedBox(height: 28),
            const Text('Great job!', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Your lesson has been saved locally.', style: TextStyle(color: Colors.white54, fontSize: 16)),
            const SizedBox(height: 8),
            const Text('The upload will continue in the background.', style: TextStyle(color: Colors.white38, fontSize: 14)),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: onGoHome,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.home_rounded),
              label: const Text('Back to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
