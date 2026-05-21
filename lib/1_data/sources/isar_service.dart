import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/isar_models.dart';

class IsarService {
  late final Isar _isar;

  Isar get instance => _isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [IsarAppConfigSchema, IsarDraftSchema, IsarUploadLogSchema],
      directory: dir.path,
    );
  }

  Future<IsarAppConfig> getOrCreateConfig() async {
    var config = await _isar.isarAppConfigs.where().findFirst();
    if (config == null) {
      config = IsarAppConfig()
        ..selectedLlmModel = 'gemini-1.5-flash'
        ..selectedTtsModel = 'gemini-3.1-flash-tts-preview';
      await _isar.writeTxn(() => _isar.isarAppConfigs.put(config!));
    }
    return config;
  }

  Future<void> saveConfig(IsarAppConfig config) async {
    await _isar.writeTxn(() => _isar.isarAppConfigs.put(config));
  }
}
