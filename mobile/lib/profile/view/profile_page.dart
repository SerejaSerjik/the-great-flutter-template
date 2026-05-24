import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'App readiness',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            const _ProfileStatusCard(
              icon: Icons.psychology_alt_outlined,
              title: 'Architecture',
              body: 'Feature layers and repositories are ready to extend.',
            ),
            const SizedBox(height: 12),
            const _ProfileStatusCard(
              icon: Icons.travel_explore,
              title: 'Routing',
              body: 'Shell navigation and named routes are in place.',
            ),
            const SizedBox(height: 12),
            const _ProfileStatusCard(
              icon: Icons.auto_awesome,
              title: 'Runtime QA',
              body: 'Marionette can inspect debug/staging builds.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStatusCard extends StatelessWidget {
  const _ProfileStatusCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(title),
        subtitle: Text(body),
      ),
    );
  }
}
