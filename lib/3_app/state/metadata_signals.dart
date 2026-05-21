import 'package:signals_flutter/signals_flutter.dart';
import '../../2_domain/entities/app_metadata.dart';
import '../../2_domain/repositories/metadata_repository.dart';
import '../../core/di/service_locator.dart';
import '../../core/error/error_handler.dart';
import '../../core/error/failures.dart';

class MetadataState {
  final _repository = sl<MetadataRepository>();

  final metadata = signal<AppMetadata?>(null);
  final isLoading = signal<bool>(false);
  final error = signal<Failure?>(null);

  Future<void> init() async {
    if (metadata.value != null) return; // Already initialized

    isLoading.value = true;
    error.value = null;
    try {
      final result = await _repository.fetchInitialMetadata();
      metadata.value = result;
    } catch (e) {
      error.value = ErrorHandler.handle(e);
    } finally {
      isLoading.value = false;
    }
  }
}

final metadataState = MetadataState();
