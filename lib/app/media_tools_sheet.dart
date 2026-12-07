import 'dart:io';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../platform/media_tools.dart';

Future<void> showMediaTools(
  BuildContext context,
  MediaToolRequest request, {
  MediaToolPlatform platform = const NativeMediaTools(),
  Future<void> Function()? beforeOpen,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: FutureBuilder<List<MediaTool>>(
          future: platform.installed(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const SizedBox(
                height: 120,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final l10n = context.l10n;
            final tools = snapshot.data ?? [];
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.mediaToolsCreateEdit,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                if (snapshot.hasError)
                  Text(l10n.mediaToolsQueryFailed),
                if (tools.isEmpty) ...[
                  Text(
                    Platform.isWindows
                        ? l10n.mediaToolsWindowsPending
                        : l10n.mediaToolsInstallHint,
                  ),
                  const SizedBox(height: 12),
                  const SelectableText('https://github.com/Joao-s02/rp_edits'),
                ],
                for (final tool in tools)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.movie_creation_outlined),
                    title: Text(tool.name),
                    subtitle: Text(l10n.mediaToolsEditCopy),
                    onTap: () async {
                      try {
                        request.toJson();
                        await beforeOpen?.call();
                        await platform.open(tool, request);
                        if (context.mounted) Navigator.pop(context);
                      } catch (error) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                error is FormatException
                                    ? error.message.toString()
                                    : l10n.mediaToolsOpenFailed,
                              ),
                            ),
                          );
                        }
                      }
                    },
                  ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
