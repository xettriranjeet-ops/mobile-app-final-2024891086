import 'package:material_ui/material_ui.dart';

// The message and Retry button shown when a request fails.
class ErrorView extends StatelessWidget {
  final VoidCallback onRetry; // what to do when Retry is pressed

  const ErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      // Scrolls if the space is small, for example when the keyboard is open.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            const SizedBox(height: 12),
            const Text(
              'Could not load data.\nCheck your internet connection.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
