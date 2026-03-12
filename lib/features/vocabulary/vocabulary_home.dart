import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/vocabulary_provider.dart';
import '../../core/constants/app_constants.dart';

class VocabularyHome extends StatefulWidget {
  const VocabularyHome({super.key});

  @override
  State<VocabularyHome> createState() => _VocabularyHomeState();
}

class _VocabularyHomeState extends State<VocabularyHome> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: AppConstants.languages.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final vocab = context.watch<VocabularyProvider>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('vocabulary', style: Theme.of(context).textTheme.displayMedium),
                  Text('learn word by word, stage by stage', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 20),
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor: AppTheme.textLight,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                    tabs: AppConstants.languages.map((lang) => Tab(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Text(lang, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                    )).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: AppConstants.languages.map((lang) => _LanguageStageList(
                  language: lang,
                  vocab: vocab,
                  currentLanguage: user.selectedLanguage,
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageStageList extends StatelessWidget {
  final String language;
  final VocabularyProvider vocab;
  final String currentLanguage;

  const _LanguageStageList({required this.language, required this.vocab, required this.currentLanguage});

  @override
  Widget build(BuildContext context) {
    final stages = vocab.getStagesForLanguage(language);
    final color = LanguageColors.primary[language] ?? AppTheme.primary;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
      itemCount: stages.length,
      itemBuilder: (_, i) {
        final stage = stages[i];
        final isComplete = vocab.isStageComplete(language, stage.id);
        final completed = vocab.getCompletedWords(language, stage.id).length;
        final isLocked = i > 0 && !vocab.isStageComplete(language, stages[i - 1].id);

        return GestureDetector(
          onTap: isLocked ? null : () => context.go('/vocabulary/stage/${stage.id}', extra: {'language': language}),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isLocked ? 0.4 : 1.0,
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isComplete ? color.withOpacity(0.08) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isComplete ? color.withOpacity(0.3) : Colors.grey.shade100,
                  width: isComplete ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(
                      color: isComplete ? color : color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: isLocked
                          ? Icon(Icons.lock_rounded, color: Colors.grey.shade400, size: 22)
                          : isComplete
                              ? const Icon(Icons.check_rounded, color: Colors.white, size: 24)
                              : Text(stage.category.name.substring(0, 1).toUpperCase(),
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(stage.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: Text('${stage.wordCount} words', style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        Text(stage.subtitle, style: const TextStyle(fontSize: 13, color: AppTheme.textLight)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: completed / stage.wordCount,
                                backgroundColor: Colors.grey.shade100,
                                color: color,
                                borderRadius: BorderRadius.circular(4),
                                minHeight: 5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('$completed/${stage.wordCount}', style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
