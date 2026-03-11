import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class SocialScreen extends StatelessWidget {
  const SocialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('community')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🌸', style: TextStyle(fontSize: 64)),
              const SizedBox(height: 24),
              Text('community coming soon', style: Theme.of(context).textTheme.headlineMedium?.copyWith(textAlign: TextAlign.center)),
              const SizedBox(height: 12),
              Text(
                'share your progress, connect with other desi language learners, and celebrate together.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(textAlign: TextAlign.center, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
