import 'package:flutter/material.dart';

class Lab4Ex1 extends StatelessWidget {
  const Lab4Ex1({super.key});

  @override
  Widget build(BuildContext context) {
    // Using both LayoutBuilder and MediaQuery for adaptive layout
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;

        // Also using MediaQuery for additional adaptive info
        final mediaQuery = MediaQuery.of(context);
        final orientation = mediaQuery.orientation;
        final isLandscape = orientation == Orientation.landscape;

        // Adaptive layout based on width and orientation
        if (isWide || (isLandscape && constraints.maxWidth >= 500)) {
          // 2-column layout for wide screens
          return const Row(
            children: [
              Expanded(flex: 1, child: ProfileInfoSection()),
              Expanded(flex: 2, child: ProfileDetailsSection()),
            ],
          );
        } else {
          // 1-column layout for narrow screens
          return const SingleChildScrollView(
            child: Column(
              children: [
                ProfileInfoSection(),
                SizedBox(height: 16),
                ProfileDetailsSection(),
              ],
            ),
          );
        }
      },
    );
  }
}

// Supporting widgets
class ProfileInfoSection extends StatelessWidget {
  const ProfileInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60)),
            const SizedBox(height: 16),
            const Text(
              'Alex Johnson',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text('alex@example.com'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
                Chip(label: Text('UI/UX')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileDetailsSection extends StatelessWidget {
  const ProfileDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About Me',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Passionate mobile developer with 5+ years of experience in Flutter. '
              'Love creating beautiful and performant applications.',
            ),
            const SizedBox(height: 24),
            const Text(
              'Work Experience',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildExperienceItem(
              'Senior Flutter Developer',
              'Tech Corp • 2022-Present',
            ),
            const SizedBox(height: 12),
            _buildExperienceItem('Mobile Developer', 'Startup Inc • 2019-2022'),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceItem(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        Text(subtitle, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
