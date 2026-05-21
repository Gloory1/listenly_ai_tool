import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:intl/intl.dart';
import '../../2_domain/entities/upload_log.dart';
import '../state/upload_service.dart';
import '../../core/theme/app_theme.dart';

class UploadLogsPage extends StatelessWidget {
  const UploadLogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        title: const Text('Upload Logs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () => uploadService.clearLogs(),
            tooltip: 'Clear Logs',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Watch((context) {
        final logs = uploadService.logs.value;

        if (logs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_rounded, size: 64, color: Colors.white.withAlpha(20)),
                const SizedBox(height: 16),
                const Text('No upload logs yet', style: TextStyle(color: Colors.white38)),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(24),
          itemCount: logs.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final log = logs[index];
            return _LogCard(log: log);
          },
        );
      }),
    );
  }
}

class _LogCard extends StatelessWidget {
  final UploadLog log;
  const _LogCard({required this.log});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    
    switch (log.status) {
      case UploadLogStatus.success:
        color = Colors.greenAccent;
        icon = Icons.check_circle_outline;
        break;
      case UploadLogStatus.failed:
        color = Colors.redAccent;
        icon = Icons.error_outline;
        break;
      case UploadLogStatus.ongoing:
        color = AppTheme.secondaryColor;
        icon = Icons.sync_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(40), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withAlpha(20), shape: BoxShape.circle),
                child: Icon(icon, size: 20, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      log.lessonTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM dd, yyyy • HH:mm:ss').format(log.timestamp),
                      style: const TextStyle(color: Colors.white38, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildIdBadge('Local ID', '#${log.localDraftId}', Colors.blueGrey),
                  if (log.supabaseLessonId != null) ...[
                    const SizedBox(height: 4),
                    _buildIdBadge('Supabase ID', 'DB-${log.supabaseLessonId}', Colors.green),
                  ],
                ],
              ),
            ],
          ),
          if (log.message != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(10)),
              child: Text(
                log.message!,
                style: TextStyle(color: log.status == UploadLogStatus.failed ? Colors.redAccent : Colors.white70, fontSize: 13, height: 1.4),
              ),
            ),
          ],
          if (log.status == UploadLogStatus.ongoing) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: log.progress > 0 ? log.progress : null,
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation(color),
                minHeight: 6,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIdBadge(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: color.withAlpha(30), borderRadius: BorderRadius.circular(4), border: Border.all(color: color.withAlpha(60))),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ', style: const TextStyle(color: Colors.white24, fontSize: 9, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(color: color.withAlpha(200), fontSize: 9, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
        ],
      ),
    );
  }
}
