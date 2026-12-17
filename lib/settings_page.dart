import 'package:flutter/material.dart';

import 'settings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownMenu<String>(
              label: const Text('Button sound'),
              expandedInsets: EdgeInsets.zero,
              initialSelection: settings.sound,
              onSelected: (value) {
                if (value != null) settings.sound = value;
              },
              dropdownMenuEntries: [
                for (final entry in AppSettings.sounds.entries)
                  DropdownMenuEntry(value: entry.key, label: entry.value),
              ],
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Dark mode'),
              secondary: Icon(
                settings.darkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              value: settings.darkMode,
              onChanged: (value) => settings.darkMode = value,
            ),
          ],
        ),
      ),
    );
  }
}
