import 'package:flutter/material.dart';

import '../../backend/format_list_parser.dart';
import '../../backend/yt_dlp_command.dart';
import '../../services/download_manager.dart';
import '../../services/format_listing_service.dart';
import '../../services/settings_service.dart';

/// Lists formats returned by `yt-dlp --list-formats` and lets the user pick
/// one to override the automatic format selection (`-f <id>`).
class FormatsDialog extends StatefulWidget {
  const FormatsDialog({
    super.key,
    required this.downloadManager,
    required this.settings,
    required this.initialUrl,
    this.onFormatSelected,
  });

  final DownloadManager downloadManager;
  final SettingsService settings;
  final String initialUrl;
  final VoidCallback? onFormatSelected;

  @override
  State<FormatsDialog> createState() => _FormatsDialogState();
}

class _FormatsDialogState extends State<FormatsDialog> {
  static const _commands = YtDlpCommandBuilder();
  static const _service = FormatListingService();

  late final TextEditingController _urlController;
  bool _loading = false;
  bool _hideImages = true;
  List<FormatRow> _rows = const [];
  String? _error;
  String? _warning;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(text: widget.initialUrl);
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final raw = _urlController.text.trim();
    if (raw.isEmpty) {
      setState(() => _error = 'Enter a video URL or ID first');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _warning = null;
      _rows = const [];
    });

    final deps = await widget.downloadManager.checkDependencies();
    if (!deps.ok) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Missing dependencies: ${deps.missing.join(', ')}';
      });
      return;
    }

    final args = _commands.buildListFormatsCommand(
      url: YtDlpCommandBuilder.buildUrl(raw),
      config: widget.downloadManager.config,
      ytDlpExecutable: deps.ytDlpPath!,
      nodePath: deps.nodePath,
      denoPath: deps.denoPath,
    );
    final result = await _service.load(args);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _rows = result.rows;
      _error = result.error;
      _warning = result.warning;
    });
  }

  Future<void> _select(FormatRow row) async {
    final updated = widget.downloadManager.config.copyWith(
      customFormatId: row.id,
    );
    await widget.settings.saveConfig(updated);
    widget.downloadManager.config = updated;
    widget.onFormatSelected?.call();
    if (mounted) Navigator.of(context).pop(row.id);
  }

  @override
  Widget build(BuildContext context) {
    final visible = _rows.where((row) => !_hideImages || !row.isImage).toList();

    return AlertDialog(
      title: const Text('Available formats'),
      content: SizedBox(
        width: 560,
        height: 440,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'Video URL or ID',
                hintText: 'https://www.youtube.com/watch?v=…',
              ),
              onSubmitted: (_) => _load(),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _loading ? null : _load,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Load formats'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    value: _hideImages,
                    onChanged: (v) =>
                        setState(() => _hideImages = v ?? true),
                    title: const Text('Hide storyboards'),
                  ),
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (_warning != null) ...[
              const SizedBox(height: 8),
              Text(
                _warning!,
                style: TextStyle(color: Colors.amber.shade700),
              ),
            ],
            const SizedBox(height: 12),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : visible.isEmpty
                      ? const Center(
                          child: Text(
                            'No formats loaded. Enter a URL and click '
                            '"Load formats".',
                          ),
                        )
                      : ListView.builder(
                          itemCount: visible.length,
                          itemBuilder: (context, index) {
                            final row = visible[index];
                            return ListTile(
                              dense: true,
                              title: Text(
                                row.id,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                row.label,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: TextButton(
                                onPressed: () => _select(row),
                                child: const Text('Use'),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
