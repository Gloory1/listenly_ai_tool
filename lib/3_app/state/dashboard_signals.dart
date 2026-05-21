import 'package:signals_flutter/signals_flutter.dart';
import '../../2_domain/entities/draft.dart';
import '../../2_domain/repositories/draft_repository.dart';
import '../../core/di/service_locator.dart';
import '../../core/error/failures.dart';
import '../../core/error/error_handler.dart';

enum DraftSortType { date, title, status, language }

class DashboardState {
  final _draftRepository = sl<DraftRepository>();

  final drafts = signal<List<Draft>>([]);
  final isLoading = signal<bool>(false);
  final error = signal<Failure?>(null);

  // Sorting & Filtering
  final sortBy = signal<DraftSortType>(DraftSortType.date);
  final filterStatus = signal<DraftStatus>(DraftStatus.all);
  final searchQuery = signal<String>('');

  late final filteredDrafts = computed(() {
    final allDrafts = drafts.value;
    final statusFilter = filterStatus.value;
    final query = searchQuery.value.trim().toLowerCase();

    // 1. Filter by status
    Iterable<Draft> result = allDrafts;
    if (statusFilter != DraftStatus.all) {
      result = result.where((d) => d.status == statusFilter);
    }

    // 2. Filter by search query
    if (query.isNotEmpty) {
      result = result.where((d) => 
        d.title.toLowerCase().contains(query) || 
        d.targetLanguage.toLowerCase().contains(query)
      );
    }

    // 3. Convert to list and sort
    final list = result.toList();

    switch (sortBy.value) {
      case DraftSortType.date:
        list.sort((a, b) => (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));
        break;
      case DraftSortType.title:
        list.sort((a, b) => a.title.compareTo(b.title));
        break;
      case DraftSortType.status:
        list.sort((a, b) => a.status.index.compareTo(b.status.index));
        break;
      case DraftSortType.language:
        list.sort((a, b) => a.targetLanguage.compareTo(b.targetLanguage));
        break;
    }

    return list;
  });

  Future<void> fetchDrafts() async {
    isLoading.value = true;
    error.value = null;
    try {
      final results = await _draftRepository.getDrafts();
      drafts.value = results;
    } catch (e) {
      error.value = ErrorHandler.handle(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteDraft(int id) async {
    try {
      await _draftRepository.deleteDraft(id);
      await fetchDrafts();
    } catch (e) {
      error.value = ErrorHandler.handle(e);
    }
  }
}

final dashboardState = DashboardState();
