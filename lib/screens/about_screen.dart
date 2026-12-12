import 'package:material_ui/material_ui.dart';

import '../app_info.dart';

// Who made the app. Nothing here changes, so it is a StatelessWidget.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // To change the photo, replace assets/profile.png.
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
              const SizedBox(height: 16),
              Text(
                studentName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text('Student ID: $studentId'),
              const SizedBox(height: 8),
              const Text('Recipe data from TheMealDB'),
            ],
          ),
        ),
      ),
    );
  }
}
