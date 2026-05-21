import '../entities/draft.dart';

abstract class DraftRepository {
  Future<List<Draft>> getDrafts();
  Future<Draft?> getDraft(int id);
  Future<int> saveDraft(Draft draft);
  Future<void> deleteDraft(int id);
}
