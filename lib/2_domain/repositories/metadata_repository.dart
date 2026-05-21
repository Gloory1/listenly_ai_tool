import '../entities/app_metadata.dart';

abstract class MetadataRepository {
  Future<AppMetadata> fetchInitialMetadata();
}
