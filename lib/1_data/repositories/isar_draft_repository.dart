import 'dart:io';

import 'package:isar/isar.dart';
import '../../2_domain/entities/draft.dart';
import '../../2_domain/repositories/draft_repository.dart';
import '../sources/isar_service.dart';
import '../models/isar_models.dart';

class IsarDraftRepository implements DraftRepository {
  final IsarService _isarService;

  IsarDraftRepository(this._isarService);

  @override
  Future<List<Draft>> getDrafts() async {
    final results = await _isarService.instance.isarDrafts.where().sortByCreatedAtDesc().findAll();
    return results.map((e) => e.toEntity()).toList();
  }

  @override
  Future<Draft?> getDraft(int id) async {
    final result = await _isarService.instance.isarDrafts.get(id);
    return result?.toEntity();
  }

  @override
  Future<int> saveDraft(Draft draft) async {
    final isarDraft = IsarDraft.fromEntity(draft);
    return await _isarService.instance.writeTxn(() => _isarService.instance.isarDrafts.put(isarDraft));
  }

  @override
  Future<void> deleteDraft(int id) async {
    final draft = await _isarService.instance.isarDrafts.get(id);
    if (draft?.localWavPath != null) {
      final file = File(draft!.localWavPath!);
      if (await file.exists()) {
        await file.delete();
      }
    }
    await _isarService.instance.writeTxn(() => _isarService.instance.isarDrafts.delete(id));
  }

  /// Implementation of Phase E: Atomic Publishing via Supabase RPC
  Future<void> publishToSupabase(Map<String, dynamic> payload) async {
    // This would use the ApiClient to call the 'create_full_lesson' RPC
    // Example: sl<ApiClient>().instance.post('/rest/v1/rpc/create_full_lesson', data: payload);
  }
}
