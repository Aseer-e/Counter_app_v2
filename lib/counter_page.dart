import 'package:flutter/material.dart';

import 'settings.dart';
import 'settings_page.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  void _update(int value) {
    setState(() => _count = value);
    widget.settings.playSound();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsPage(settings: widget.settings),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$_count',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 112,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  iconSize: 48,
                  tooltip: 'Decrement',
                  onPressed: () => _update(_count - 1),
                  icon: const Icon(Icons.remove),
                ),
                const SizedBox(width: 32),
                IconButton.filled(
                  iconSize: 48,
                  tooltip: 'Increment',
                  onPressed: () => _update(_count + 1),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: () => _update(0),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
