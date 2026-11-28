import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../data/catalog.dart';
import '../data/models.dart';

class Store extends StatelessWidget {
  const Store({super.key});
  void showProduct(BuildContext context, Product p) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Design.inset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                p.image,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: Design.inset),
              Text(p.title, style: Theme.of(ctx).textTheme.headlineSmall),
              Text(p.price),
              const SizedBox(height: Design.gap),
              Text(p.detail),
              const SizedBox(height: Design.inset),
              const Text('Sample product · Display only'),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ContentWidth(
    child: ListView(
      padding: const EdgeInsets.all(Design.inset),
      children: [
        Text('Sample products', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: Design.inset),
        LayoutBuilder(
          builder: (context, box) {
            final columns = box.maxWidth < 300 ? 1 : 2;
            final width = (box.maxWidth - (columns - 1) * Design.gap) / columns;
            return Wrap(
              spacing: Design.gap,
              runSpacing: Design.gap,
              children: [
                for (final p in products)
                  SizedBox(
                    width: width,
                    child: DemoCard(
                      child: InkWell(
                        onTap: () => showProduct(context, p),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AspectRatio(
                              aspectRatio: 1.5,
                              child: Image.asset(p.image, fit: BoxFit.cover),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(Design.inset),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  Text(p.price),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    ),
  );
}

class Blogs extends StatelessWidget {
  const Blogs({super.key});
  @override
  Widget build(BuildContext context) => ContentWidth(
    child: ListView.separated(
      padding: const EdgeInsets.all(Design.inset),
      separatorBuilder: (_, _) => const SizedBox(height: Design.gap),
      itemCount: articles.length,
      itemBuilder: (context, i) {
        final article = articles[i];
        return DemoCard(
          child: ListTile(
            title: Text(article.title),
            subtitle: Text(article.author),
            trailing: const Icon(Design.detail),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => Scaffold(
                  appBar: AppBar(title: const Text('Blogs')),
                  body: SafeArea(
                    child: ContentWidth(
                      child: ListView(
                        padding: const EdgeInsets.all(Design.space),
                        children: [
                          Text(
                            article.title,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: Design.gap),
                          Text('By ${article.author}'),
                          const SizedBox(height: Design.space),
                          Text(
                            article.body,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
