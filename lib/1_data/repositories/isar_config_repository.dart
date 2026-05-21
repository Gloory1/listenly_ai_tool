import '../../2_domain/entities/app_config.dart';
import '../../2_domain/repositories/config_repository.dart';
import '../sources/isar_service.dart';
import '../models/isar_models.dart';

class IsarConfigRepository implements ConfigRepository {
  final IsarService _isarService;

  IsarConfigRepository(this._isarService);

  @override
  Future<AppConfig> getConfig() async {
    final isarConfig = await _isarService.getOrCreateConfig();
    return isarConfig.toEntity();
  }

  @override
  Future<void> saveConfig(AppConfig config) async {
    final isarConfig = IsarAppConfig.fromEntity(config);
    await _isarService.saveConfig(isarConfig);
  }
}
