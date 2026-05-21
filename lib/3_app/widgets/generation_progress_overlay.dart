import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../2_domain/entities/generation_status.dart';
import '../../core/theme/app_theme.dart';

class GenerationProgressOverlay extends StatelessWidget {
  final GenerationStatus status;
  final VoidCallback? onClose;

  const GenerationProgressOverlay({
    super.key,
    required this.status,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final isSuccess = status.currentStep == GenerationStepType.success;
    final isError = status.currentStep == GenerationStepType.error;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
      child: Container(
        color: Colors.black.withAlpha(160),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              color: AppTheme.cardColor,
              elevation: 20,
              shadowColor: Colors.black.withAlpha(100),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
                side: BorderSide(color: Colors.white.withAlpha(15), width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildAnimatedIcon(isSuccess, isError),
                    const SizedBox(height: 28),
                    Text(
                      status.stepTitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isError ? Colors.redAccent : Colors.white,
                          ),
                    ),
                    const SizedBox(height: 12),
                    if (isError)
                      _buildErrorBox(context, status.detail)
                    else
                      Text(
                        status.detail,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withAlpha(150),
                              height: 1.5,
                            ),
                      ),
                    const SizedBox(height: 36),
                    if (!isSuccess && !isError) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: status.progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withAlpha(10),
                          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                    _buildStepList(),
                    const SizedBox(height: 32),
                    if (isSuccess || isError)
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: onClose,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isError ? Colors.redAccent : AppTheme.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 0,
                          ),
                          child: Text(
                            isSuccess ? 'View Lesson' : 'Close',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorBox(BuildContext context, String error) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(60),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.redAccent.withAlpha(40)),
      ),
      constraints: const BoxConstraints(maxHeight: 200),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: SelectableText(
                error,
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontSize: 13,
                  fontFamily: 'monospace',
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: error));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Error copied to clipboard'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 16, color: Colors.white60),
            label: const Text('Copy Full Error', style: TextStyle(color: Colors.white60, fontSize: 12)),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              backgroundColor: Colors.white.withAlpha(10),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedIcon(bool isSuccess, bool isError) {
    if (isSuccess) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.green.withAlpha(30),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check_circle_rounded, size: 64, color: Colors.greenAccent),
      );
    }
    if (isError) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.red.withAlpha(30),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.error_rounded, size: 64, color: Colors.redAccent),
      );
    }
    return SizedBox(
      height: 70,
      width: 70,
      child: CircularProgressIndicator(
        strokeWidth: 5,
        valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
        backgroundColor: Colors.white.withAlpha(10),
      ),
    );
  }

  Widget _buildStepList() {
    return Column(
      children: GenerationStepType.values
          .where((t) => t != GenerationStepType.success && t != GenerationStepType.error)
          .map((step) => _buildStepItem(step))
          .toList(),
    );
  }

  Widget _buildStepItem(GenerationStepType step) {
    final isDone = status.currentStep.index > step.index;
    final isCurrent = status.currentStep == step;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle_rounded : (isCurrent ? Icons.radio_button_checked : Icons.radio_button_off),
            size: 22,
            color: isDone ? Colors.greenAccent : (isCurrent ? AppTheme.primaryColor : Colors.white.withAlpha(50)),
          ),
          const SizedBox(width: 16),
          Text(
            _getStepName(step),
            style: TextStyle(
              fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
              color: isCurrent ? Colors.white : (isDone ? Colors.white.withAlpha(180) : Colors.white.withAlpha(80)),
            ),
          ),
          if (isCurrent) ...[
            const Spacer(),
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white70),
            ),
          ],
        ],
      ),
    );
  }

  String _getStepName(GenerationStepType step) {
    switch (step) {
      case GenerationStepType.scripting: return 'Generating Script';
      case GenerationStepType.voiceMapping: return 'Mapping Voices';
      case GenerationStepType.audioProcessing: return 'Engineering Audio';
      case GenerationStepType.translation: return 'Translating Content';
      case GenerationStepType.publishing: return 'Saving Draft';
      default: return '';
    }
  }
}
