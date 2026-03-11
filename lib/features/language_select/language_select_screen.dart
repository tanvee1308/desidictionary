import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/constants/app_constants.dart';

class LanguageSelectScreen extends StatefulWidget {
  const LanguageSelectScreen({super.key});

  @override
  State<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends State<LanguageSelectScreen> {
  String? _selected;
  final _nameController = TextEditingController();

  static const _languageData = [
    {'lang': 'Hindi', 'script': 'हिन्दी', 'tagline': 'spoken by 600M+ people', 'emoji': '🇮🇳'},
    {'lang': 'Gujarati', 'script': 'ગુજરાતી', 'tagline': 'the language of traders & poets', 'emoji': '🧡'},
    {'lang': 'Marathi', 'script': 'मराठी', 'tagline': 'the pride of Maharashtra', 'emoji': '🌿'},
    {'lang': 'Punjabi', 'script': 'ਪੰਜਾਬੀ', 'tagline': 'bold, warm, and musical', 'emoji': '💙'},
    {'lang': 'Urdu', 'script': 'اردو', 'tagline': 'the language of poetry & love', 'emoji': '🌙'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'which language\nare you reclaiming?',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(height: 1.2),
              ),
              const SizedBox(height: 8),
              Text(
                'you can add more languages later',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'your name (optional)',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _languageData.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final item = _languageData[i];
                    final lang = item['lang']!;
                    final isSelected = _selected == lang;
                    final color = LanguageColors.primary[lang] ?? AppTheme.primary;

                    return GestureDetector(
                      onTap: () => setState(() => _selected = lang),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isSelected ? color.withOpacity(0.1) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? color : Colors.grey.shade100,
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected
                              ? [BoxShadow(color: color.withOpacity(0.15), blurRadius: 16, offset: const Offset(0, 4))]
                              : [],
                        ),
                        child: Row(
                          children: [
                            Text(item['emoji']!, style: const TextStyle(fontSize: 32)),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(lang, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isSelected ? color : AppTheme.textDark)),
                                      const SizedBox(width: 8),
                                      Text(item['script']!, style: TextStyle(fontSize: 16, color: isSelected ? color : AppTheme.textLight)),
                                    ],
                                  ),
                                  Text(item['tagline']!, style: TextStyle(fontSize: 13, color: AppTheme.textLight)),
                                ],
                              ),
                            ),
                            if (isSelected) Icon(Icons.check_circle_rounded, color: color),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selected == null ? null : () {
                    final provider = context.read<UserProvider>();
                    provider.setLanguage(_selected!);
                    if (_nameController.text.isNotEmpty) {
                      provider.setName(_nameController.text.trim());
                    }
                    context.go('/home');
                  },
                  child: const Text('let\'s go →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
