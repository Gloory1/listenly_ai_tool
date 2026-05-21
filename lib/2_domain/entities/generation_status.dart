import 'package:flutter/material.dart';

enum GenerationStepType {
  scripting,
  voiceMapping,
  audioProcessing,
  translation,
  publishing,
  success,
  error
}

class GenerationStatus {
  final GenerationStepType currentStep;
  final String detail;
  final double? progress; // 0.0 to 1.0, null if indeterminate

  const GenerationStatus({
    required this.currentStep,
    required this.detail,
    this.progress,
  });

  String get stepTitle {
    switch (currentStep) {
      case GenerationStepType.scripting:
        return 'AI Scripting';
      case GenerationStepType.voiceMapping:
        return 'Voice Mapping';
      case GenerationStepType.audioProcessing:
        return 'Audio Engineering';
      case GenerationStepType.translation:
        return 'Token-Optimized Translation';
      case GenerationStepType.publishing:
        return 'Atomic Publishing';
      case GenerationStepType.success:
        return 'Generation Complete';
      case GenerationStepType.error:
        return 'Generation Failed';
    }
  }

  IconData get stepIcon {
    switch (currentStep) {
      case GenerationStepType.scripting:
        return Icons.edit_note_rounded;
      case GenerationStepType.voiceMapping:
        return Icons.record_voice_over_rounded;
      case GenerationStepType.audioProcessing:
        return Icons.settings_voice_rounded;
      case GenerationStepType.translation:
        return Icons.translate_rounded;
      case GenerationStepType.publishing:
        return Icons.cloud_upload_rounded;
      case GenerationStepType.success:
        return Icons.check_circle_rounded;
      case GenerationStepType.error:
        return Icons.error_rounded;
    }
  }
}
