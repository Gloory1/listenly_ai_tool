import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../state/script_signals.dart';
import '../state/upload_service.dart';
import '../widgets/script_text_controller.dart';
import '../widgets/generation_progress_overlay.dart';
import '../../2_domain/entities/generation_status.dart';
import '../widgets/common/app_widgets.dart';
import '../../core/theme/app_theme.dart';
import 'audio_preview_page.dart';

class ScriptEditorPage extends StatefulWidget {
  const ScriptEditorPage({super.key});

  @override
  State<ScriptEditorPage> createState() => _ScriptEditorPageState();
}

class _ScriptEditorPageState extends State<ScriptEditorPage> {
  late final ScriptTextController _controller;
  late final TextEditingController _titleController;
  late final TextEditingController _subtitleController;
  late final ScrollController _scrollController;
  Timer? _debounceTimer;

  // Prevents the controller → signal feedback loop when the signal
  // is updated externally (e.g., by the AI generation response).
  bool _isUpdatingFromSignal = false;

  late final EffectCleanup _rawTextEffect;
  late final EffectCleanup _titleEffect;
  late final EffectCleanup _subtitleEffect;
  late final ScrollController _gutterScrollController;

  @override
  void initState() {
    super.initState();
    _controller = ScriptTextController();
    _titleController = TextEditingController(text: scriptState.title.peek());
    _subtitleController = TextEditingController(
      text: scriptState.subtitle.peek(),
    );
    _scrollController = ScrollController();
    _gutterScrollController = ScrollController();

    // Sync gutter with main scroll
    _scrollController.addListener(() {
      if (_gutterScrollController.hasClients) {
        _gutterScrollController.jumpTo(_scrollController.offset);
      }
    });

    // Seed the controller with whatever text is already in the signal
    _controller.text = scriptState.rawText.peek();

    // User edits controller → push to signal
    _controller.addListener(_onControllerChanged);
    _titleController.addListener(() {
      scriptState.title.value = _titleController.text;
    });
    _subtitleController.addListener(() {
      scriptState.subtitle.value = _subtitleController.text;
    });

    // Signal changes externally (AI generation result) → push to controller
    _rawTextEffect = effect(() {
      final newText = scriptState.rawText.value;
      if (_controller.text != newText) {
        _controller.text = newText;
        _controller.selection = TextSelection.collapsed(offset: newText.length);
      }
    });

    _titleEffect = effect(() {
      final newTitle = scriptState.title.value;
      if (_titleController.text != newTitle) {
        _titleController.text = newTitle;
      }
    });

    _subtitleEffect = effect(() {
      final newSubtitle = scriptState.subtitle.value;
      if (_subtitleController.text != newSubtitle) {
        _subtitleController.text = newSubtitle;
      }
    });
  }

  void _onControllerChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      scriptState.updateText(_controller.text);
    });
  }

  void _showFinishOptions(BuildContext context) {
    if (scriptState.title.peek().trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a lesson title first')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Finish Lesson',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'How would you like to proceed?',
              style: TextStyle(color: Colors.white54, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildOption(
              icon: Icons.save_outlined,
              label: 'Save as Draft',
              desc: 'Save text and return to dashboard',
              onTap: () async {
                Navigator.pop(context);
                await scriptState.saveAsDraft();
                if (mounted) Navigator.pop(context);
              },
            ),
            _buildOption(
              icon: Icons.bolt_rounded,
              label: 'Generate Audio Now',
              desc: 'Wait here while audio is generated',
              color: AppTheme.primaryColor,
              onTap: () {
                Navigator.pop(context);
                scriptState.startAudioGeneration();
              },
            ),
            _buildOption(
              icon: Icons.hourglass_empty_rounded,
              label: 'Generate in Background',
              desc: 'Save and generate audio while you work',
              onTap: () async {
                Navigator.pop(context);
                final id = await scriptState.saveAsDraft(isSilent: true);
                final draft = await scriptState.getDraft(id);
                if (draft != null) {
                  uploadService.startBackgroundGeneration(draft);
                }
                if (mounted) Navigator.pop(context);
              },
            ),
            _buildOption(
              icon: Icons.cloud_upload_outlined,
              label: 'Generate & Publish Background',
              desc: 'Full auto: generate audio and upload to cloud',
              color: AppTheme.secondaryColor,
              onTap: () async {
                Navigator.pop(context);
                final id = await scriptState.saveAsDraft(isSilent: true);
                final draft = await scriptState.getDraft(id);
                if (draft != null) {
                  uploadService.startBackgroundGeneration(
                    draft,
                    publishAfter: true,
                  );
                }
                if (mounted) Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required String desc,
    required VoidCallback onTap,
    Color? color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (color ?? Colors.white).withAlpha(20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color ?? Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    desc,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.white24),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _rawTextEffect();
    _titleEffect();
    _subtitleEffect();
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    _titleController.dispose();
    _subtitleController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppTheme.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppTheme.backgroundColor,
            title: Watch((context) {
              return Text(
                scriptState.title.value,
                style: const TextStyle(fontSize: 18),
              );
            }),
            actions: [
              Watch((context) {
                final metrics = scriptState.scriptMetrics.value;
                final isGenerating = scriptState.isGeneratingScript.value;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildMetricItem(
                      metrics.isValid
                          ? Icons.verified_rounded
                          : Icons.report_gmailerrorred_rounded,
                      metrics.isValid ? 'Valid' : 'Fix Errors',
                      metrics.isValid ? AppTheme.primaryColor : Colors.redAccent,
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: ElevatedButton.icon(
                        onPressed: isGenerating
                            ? null
                            : () => _showFinishOptions(context),
                        icon: const Icon(Icons.check_circle_outline, size: 18),
                        label: const Text('Finish Lesson'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
          body: Column(
            children: [
              _buildTitleSection(),
              _buildHelperToolbar(),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                  decoration: BoxDecoration(
                    color: AppTheme.cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF1E293B)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(20),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: TextField(
                    controller: _controller,
                    scrollController: _scrollController,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText:
                          'Enter script here...\n\nExample:\nSaeed: [happy] Hello there!\nSara: [curious] Are you ready? [excited] Let\'s go!',
                      hintStyle: TextStyle(color: Colors.white.withAlpha(20)),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 15,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      fillColor: AppTheme.cardColor,
                    ),
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 17,
                      height: 1.7, // Fixed line height for alignment
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
              _buildMetricsBar(),
            ],
          ),
        ),

        // Generation status overlay (both AI scripting and audio phases)
        Watch((context) {
          final status = scriptState.generationStatus.value;
          if (status == null) return const SizedBox.shrink();

          return GenerationProgressOverlay(
            status: status,
            onClose: () {
              final hasAudio = scriptState.audioResult.peek() != null;
              final isSuccess =
                  status.currentStep == GenerationStepType.success;

              scriptState.clearStatus();

              // Navigate to preview only when audio has been generated successfully
              if (isSuccess && hasAudio) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AudioPreviewPage()),
                );
              }
            },
          );
        }),
      ],
    );
  }

  Widget _buildMetricsBar() {
    return Watch((context) {
      final metrics = scriptState.scriptMetrics.value;
      final config = scriptState.lessonConfig.value;
      final speakers = config?.speakerNames ?? [];

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          border: const Border(top: BorderSide(color: Color(0xFF1E293B))),
        ),
        child: Row(
          children: [
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(text: scriptState.rawText.peek()),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Script copied to clipboard'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              icon: const Icon(Icons.copy_all_rounded, size: 18),
              label: const Text('Copy All'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white70,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
            const SizedBox(width: 16),
            _buildMetricItem(
              Icons.short_text_rounded,
              '${metrics.totalWordCount} words',
              Colors.white70,
            ),
            const Spacer(),
            if (speakers.isNotEmpty)
              _buildSpeakerMetric(
                speakers[0],
                metrics.sentenceCountPerSpeaker[speakers[0]] ?? 0,
                AppTheme.primaryColor,
              ),
            if (speakers.length > 1) ...[
              const SizedBox(width: 16),
              _buildSpeakerMetric(
                speakers[1],
                metrics.sentenceCountPerSpeaker[speakers[1]] ?? 0,
                AppTheme.secondaryColor,
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildMetricItem(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSpeakerMetric(String name, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$name:',
            style: TextStyle(
              color: color.withAlpha(180),
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '$count sentences',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelperToolbar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Row(
        children: [
          _buildInfoChip(
            Icons.person_rounded,
            'Speaker:',
            AppTheme.primaryColor,
          ),
          const SizedBox(width: 16),
          _buildInfoChip(
            Icons.auto_fix_high_rounded,
            '[emotion]',
            const Color(0xFFFBBF24),
          ),
          const Spacer(),
          const AppInfoText('Format: Name: [emotion] Text'),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            decoration: const InputDecoration(
              hintText: 'Lesson Title...',
              hintStyle: TextStyle(color: Colors.white24),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 10,
              ),
              isDense: true,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: _subtitleController,
            style: const TextStyle(color: Colors.white60, fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'Add a short subtitle or summary...',
              hintStyle: TextStyle(color: Colors.white24),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 10,
              ),
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(color: Colors.white12, height: 1),
        ],
      ),
    );
  }
}
