import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../data/content.dart';
import '../widgets/common.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => PageBody(
    title: 'Learn',
    subtitle: 'Build your knowledge and confidence.',
    onBack: onBack,
    children: const [ArticleList()],
  );
}

class ArticleList extends StatelessWidget {
  const ArticleList({super.key, this.showRead = false});

  final bool showRead;

  @override
  Widget build(BuildContext context) {
    final read = AppScope.of(context).articlesRead;
    return Column(
      children: [
        for (final a in articles)
          ListCard(
            icon: a.icon,
            iconColor: a.accent,
            tint: a.tint,
            title: a.title,
            subtitle: a.subtitle,
            done: showRead && read.contains(a.id),
            onTap: () {
              AppScope.read(context).markArticleRead(a.id);
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => ArticleScreen(a)));
            },
          ),
      ],
    );
  }
}

class ArticleScreen extends StatelessWidget {
  const ArticleScreen(this.article, {super.key});

  final Article article;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SubPage(
      title: article.title,
      children: [
        for (final (heading, body) in article.sections)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SoftCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(heading, style: text.titleMedium),
                  const SizedBox(height: 6),
                  SelectableText(body, style: text.bodyLarge),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
