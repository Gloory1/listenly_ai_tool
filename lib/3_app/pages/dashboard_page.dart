import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:intl/intl.dart';
import '../../2_domain/entities/draft.dart';
import '../state/dashboard_signals.dart';
import '../state/script_signals.dart';
import '../state/upload_service.dart';
import '../widgets/error_view.dart';
import '../widgets/common/app_widgets.dart';
import '../../core/theme/app_theme.dart';
import 'audio_preview_page.dart';
import 'create_lesson_page.dart';
import 'script_editor_page.dart';
import 'settings_page.dart';
import 'upload_logs_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    dashboardState.fetchDrafts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text('My Lessons', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UploadLogsPage())),
            tooltip: 'Upload Logs',
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())),
            tooltip: 'Settings',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          _buildFilterBar(),
          Expanded(
            child: Watch((context) {
              final drafts = dashboardState.filteredDrafts.value;
              final isLoading = dashboardState.isLoading.value;
              final error = dashboardState.error.value;

              if (isLoading && drafts.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (error != null && drafts.isEmpty) {
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: ErrorView(
                      failure: error,
                      onRetry: dashboardState.fetchDrafts,
                    ),
                  ),
                );
              }

              if (drafts.isEmpty) {
                return _buildEmptyState();
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                itemCount: drafts.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) => DraftCard(
                  draft: drafts[index],
                  index: drafts.length - index,
                ),
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateLessonPage())),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Create New Lesson', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                onChanged: (v) => dashboardState.searchQuery.value = v,
                decoration: const InputDecoration(
                  hintText: 'Search lessons...',
                  prefixIcon: Icon(Icons.search, size: 20, color: Colors.white38),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
          const SizedBox(width: 12),
          _buildSortMenu(),
          const SizedBox(width: 8),
          _buildFilterMenu(),
        ],
      ),
    );
  }

  Widget _buildSortMenu() {
    return Watch((context) {
      final currentSort = dashboardState.sortBy.value;
      return PopupMenuButton<DraftSortType>(
        icon: Icon(Icons.sort_rounded, color: AppTheme.primaryColor),
        tooltip: 'Sort by',
        onSelected: (type) => dashboardState.sortBy.value = type,
        itemBuilder: (context) => [
          _buildSortItem(DraftSortType.date, 'Date', Icons.calendar_today, currentSort),
          _buildSortItem(DraftSortType.title, 'Title', Icons.title, currentSort),
          _buildSortItem(DraftSortType.status, 'Status', Icons.info_outline, currentSort),
          _buildSortItem(DraftSortType.language, 'Language', Icons.language, currentSort),
        ],
      );
    });
  }

  PopupMenuItem<DraftSortType> _buildSortItem(DraftSortType type, String label, IconData icon, DraftSortType current) {
    return PopupMenuItem(
      value: type,
      child: Row(
        children: [
          Icon(icon, size: 18, color: type == current ? AppTheme.primaryColor : Colors.white60),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(color: type == current ? AppTheme.primaryColor : Colors.white)),
        ],
      ),
    );
  }

  Widget _buildFilterMenu() {
    return Watch((context) {
      final currentFilter = dashboardState.filterStatus.value;
      return PopupMenuButton<DraftStatus>(
        icon: Icon(Icons.filter_list_rounded, color: currentFilter != DraftStatus.all ? AppTheme.secondaryColor : Colors.white60),
        tooltip: 'Filter by status',
        onSelected: (status) {
          dashboardState.filterStatus.value = status;
        },
        itemBuilder: (context) => [
          const PopupMenuItem(value: DraftStatus.all, child: Text('All Statuses')),
          _buildFilterItem(DraftStatus.draft, 'Text Ready', currentFilter),
          _buildFilterItem(DraftStatus.audioGenerated, 'Audio Ready', currentFilter),
          _buildFilterItem(DraftStatus.uploading, 'Uploading', currentFilter),
          _buildFilterItem(DraftStatus.uploaded, 'Published', currentFilter),
          _buildFilterItem(DraftStatus.failed, 'Failed', currentFilter),
        ],
      );
    });
  }

  PopupMenuItem<DraftStatus> _buildFilterItem(DraftStatus status, String label, DraftStatus current) {
    return PopupMenuItem(
      value: status,
      child: Text(label, style: TextStyle(color: status == current ? AppTheme.secondaryColor : Colors.white)),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome_motion_outlined, size: 80, color: Colors.white10),
          const SizedBox(height: 24),
          Text(
            'No lessons found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white38),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by creating your first script!',
            style: TextStyle(color: Colors.white24),
          ),
        ],
      ),
    );
  }
}

class DraftCard extends StatelessWidget {
  final Draft draft;
  final int index;
  const DraftCard({super.key, required this.draft, required this.index});

  @override
  Widget build(BuildContext context) {
    final dateStr = draft.createdAt != null 
        ? DateFormat('MMM dd, HH:mm').format(draft.createdAt!)
        : 'Recent';

    return Watch((context) {
      // Live state from service takes precedence over stored DB state
      final liveStatus = uploadService.uploadStatus[draft.id] ?? draft.status;
      final liveProgress = uploadService.uploadProgress[draft.id] ?? draft.uploadProgress;

      return AppCard(
        onTap: () async {
          if (liveStatus == DraftStatus.uploading) return;
          
          await scriptState.loadDraft(draft);
          if (context.mounted) {
            if (liveStatus == DraftStatus.audioGenerated || 
                liveStatus == DraftStatus.failed || 
                liveStatus == DraftStatus.uploaded) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AudioPreviewPage()));
            } else {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ScriptEditorPage()));
            }
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '#$index',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(liveStatus),
                const Spacer(),
                Text(dateStr, style: const TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.description_outlined, color: AppTheme.primaryColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(draft.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          _buildMetaInfo(Icons.language_rounded, draft.targetLanguage, Colors.greenAccent),
                          _buildMetaInfo(Icons.bar_chart_rounded, draft.difficultyLevel, Colors.blueAccent),
                          _buildMetaInfo(Icons.category_outlined, draft.genre, Colors.orangeAccent),
                          _buildMetaInfo(Icons.layers_outlined, draft.lessonType, Colors.purpleAccent),
                          _buildMetaInfo(Icons.people_outline_rounded, '${draft.speakerNames.length} Speakers', Colors.tealAccent),
                        ],
                      ),
                    ],
                  ),
                ),
                _buildActions(context, liveStatus),
              ],
            ),
            if (liveStatus == DraftStatus.uploading) ...[
              const SizedBox(height: 16),
              Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: liveProgress,
                      backgroundColor: Colors.white12,
                      valueColor: AlwaysStoppedAnimation<Color>(AppTheme.secondaryColor),
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${(liveProgress * 100).toInt()}%', style: TextStyle(color: AppTheme.secondaryColor, fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildStatusBadge(DraftStatus status) {
    Color color;
    String label;
    IconData icon;

    switch (status) {
      case DraftStatus.draft:
        color = Colors.amber;
        label = 'TEXT READY';
        icon = Icons.edit_note_rounded;
        break;
      case DraftStatus.audioGenerated:
        color = Colors.blue;
        label = 'AUDIO READY';
        icon = Icons.headphones_rounded;
        break;
      case DraftStatus.uploading:
        color = AppTheme.secondaryColor;
        label = 'UPLOADING';
        icon = Icons.cloud_upload_outlined;
        break;
      case DraftStatus.uploaded:
        color = Colors.green;
        label = 'PUBLISHED';
        icon = Icons.cloud_done_outlined;
        break;
      case DraftStatus.failed:
        color = Colors.redAccent;
        label = 'FAILED';
        icon = Icons.error_outline;
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withAlpha(51)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context, DraftStatus status) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (status == DraftStatus.draft) ...[
          _buildActionButton(
            icon: Icons.bolt_rounded,
            label: 'Gen Audio',
            color: Colors.amber,
            onPressed: () {
              scriptState.loadDraft(draft);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ScriptEditorPage()));
            },
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            icon: Icons.rocket_launch_rounded,
            label: 'Gen & Publish',
            color: AppTheme.secondaryColor,
            onPressed: () => uploadService.generateAndUpload(draft),
          ),
        ],
        if (status == DraftStatus.audioGenerated) ...[
          _buildActionButton(
            icon: Icons.visibility_outlined,
            label: 'Preview',
            color: Colors.blue,
            onPressed: () async {
              await scriptState.loadDraft(draft);
              if (context.mounted) {
                Navigator.push(context, MaterialPageRoute(builder: (_) =>  const AudioPreviewPage()));
              }
            },
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            icon: Icons.cloud_upload_outlined,
            label: 'Publish Now',
            color: AppTheme.secondaryColor,
            onPressed: () => uploadService.startUpload(draft),
          ),
        ],
        if (status == DraftStatus.failed) ...[
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.redAccent, size: 20),
            onPressed: () => _showErrorDetails(context),
            tooltip: 'View Error Details',
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.orangeAccent, size: 20),
            onPressed: () => uploadService.startUpload(draft),
            tooltip: 'Retry Upload',
          ),
        ],
        IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.white24, size: 20),
          onPressed: () => _confirmDelete(context, draft.id),
        ),
      ],
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, required Color color, required VoidCallback onPressed}) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16, color: color),
      label: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        backgroundColor: color.withAlpha(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildMetaInfo(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(5),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white.withAlpha(10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color.withAlpha(180)),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  void _showErrorDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.redAccent),
            const SizedBox(width: 12),
            const Text('Upload Failed', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Reason:', style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                draft.error ?? 'Unknown error occurred during the publishing process.',
                style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
              ),
            ),
            const SizedBox(height: 20),
            const Text('How would you like to retry?', style: TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Simple retry: reuse translations, just try uploading again
              uploadService.startUpload(draft);
            },
            child: const Text('Retry Upload (Use Cache)'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              // Full retry: Clear cache and re-translate everything
              final cleanDraft = draft.copyWith(cachedTranslations: {});
              uploadService.startUpload(cleanDraft);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Full Re-Generate & Publish'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text('Delete lesson?'),
        content: const Text('This will remove the local draft and any generated audio.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              dashboardState.deleteDraft(id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
