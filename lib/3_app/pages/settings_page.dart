import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../state/settings_signals.dart';
import '../state/metadata_signals.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final TextEditingController _credentialsController;
  late final TextEditingController _projectIdController;
  late final TextEditingController _regionController;
  late final TextEditingController _llmModelController;
  late final TextEditingController _ttsModelController;
  late final TextEditingController _supabaseUrlController;
  late final TextEditingController _supabaseKeyController;

  @override
  void initState() {
    super.initState();
    _credentialsController = TextEditingController();
    _projectIdController = TextEditingController();
    _regionController = TextEditingController();
    _llmModelController = TextEditingController();
    _ttsModelController = TextEditingController();
    _supabaseUrlController = TextEditingController();
    _supabaseKeyController = TextEditingController();

    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await settingsState.loadConfig();
    final config = settingsState.config.peek();
    
    _credentialsController.text = config.vertexAiCredentialsJson ?? '';
    _projectIdController.text = config.gcpProjectId ?? '';
    _regionController.text = config.gcpRegion ?? '';
    _llmModelController.text = config.selectedLlmModel ?? '';
    _ttsModelController.text = config.selectedTtsModel ?? '';
    _supabaseUrlController.text = config.supabaseUrl ?? '';
    _supabaseKeyController.text = config.supabaseAnonKey ?? '';
  }

  @override
  void dispose() {
    _credentialsController.dispose();
    _projectIdController.dispose();
    _regionController.dispose();
    _llmModelController.dispose();
    _ttsModelController.dispose();
    _supabaseUrlController.dispose();
    _supabaseKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Watch((context) {
        final isSaving = settingsState.isSaving.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection(
                title: 'Google Cloud / Vertex AI',
                icon: Icons.cloud_outlined,
                children: [
                  TextField(
                    controller: _credentialsController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Service Account JSON',
                      alignLabelWithHint: true,
                    ),
                    onChanged: settingsState.updateVertexJson,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _projectIdController,
                          decoration: const InputDecoration(labelText: 'Project ID'),
                          onChanged: settingsState.updateProjectId,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _regionController,
                          decoration: const InputDecoration(labelText: 'Region'),
                          onChanged: settingsState.updateRegion,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _buildSection(
                title: 'Model Configuration',
                icon: Icons.settings_input_component_outlined,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _llmModelController,
                          decoration: const InputDecoration(labelText: 'LLM Model'),
                          onChanged: settingsState.updateLlmModel,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _ttsModelController,
                          decoration: const InputDecoration(labelText: 'TTS Model'),
                          onChanged: settingsState.updateTtsModel,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _buildSection(
                title: 'Supabase',
                icon: Icons.storage_outlined,
                children: [
                  TextField(
                    controller: _supabaseUrlController,
                    decoration: const InputDecoration(labelText: 'Supabase URL'),
                    onChanged: settingsState.updateSupabaseUrl,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _supabaseKeyController,
                    decoration: const InputDecoration(labelText: 'Anon Key'),
                    obscureText: true,
                    onChanged: settingsState.updateSupabaseKey,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSaving ? null : () async {
                    await settingsState.save();
                    // Re-fetch metadata immediately so the user doesn't have to
                    // go back and press Retry after entering credentials
                    metadataState.init();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Settings saved — refreshing lesson parameters...')),
                      );
                    }
                  },
                  child: isSaving 
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text('Save Changes'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSection({required String title, required IconData icon, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Theme.of(context).primaryColor),
            const SizedBox(width: 8),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }
}
