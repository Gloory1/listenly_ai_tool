import '../../2_domain/entities/app_metadata.dart';
import '../../2_domain/repositories/metadata_repository.dart';
import '../../core/network/api_client.dart';

class SupabaseMetadataRepository implements MetadataRepository {
  final ApiClient _apiClient;

  SupabaseMetadataRepository(this._apiClient);

  @override
  Future<AppMetadata> fetchInitialMetadata() async {
    // Calling the RPC you provided: initialization_setup
    final response = await _apiClient.instance.post(
      '/rest/v1/rpc/get_listenly_metadata', // Assuming the RPC name is this
    );

    return AppMetadata.fromJson(response.data);
  }
}
