import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Sample flow')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Use this placeholder flow as a starting point.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            const _OnboardingStepCard(
              icon: Icons.layers_outlined,
              title: 'Feature structure',
              body: 'Keep UI, domain, and data responsibilities separated.',
            ),
            const SizedBox(height: 12),
            const _OnboardingStepCard(
              icon: Icons.route_outlined,
              title: 'Routes and guards',
              body: 'Add named routes, metadata, redirects, and deep links.',
            ),
            const SizedBox(height: 12),
            const _OnboardingStepCard(
              icon: Icons.verified_outlined,
              title: 'Tests and QA',
              body:
                  'Promote real flows into widget, integration, and '
                  'Patrol tests.',
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.go('/discovery'),
              icon: const Icon(Icons.check),
              label: const Text('Continue to shell'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingStepCard extends StatelessWidget {
  const _OnboardingStepCard({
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
