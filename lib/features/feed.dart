import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../data/catalog.dart';
import '../data/models.dart';
import '../data/repository.dart';

class Feed extends StatelessWidget {
  const Feed(this.repository, {super.key});
  final CherryRepository repository;
  Future<void> share(BuildContext context, Post post) async {
    final friend = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                'Share with a demo friend',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              subtitle: const Text('Local simulation only'),
            ),
            for (final name in friends)
              ListTile(
                title: Text(name),
                trailing: const Icon(Design.share),
                onTap: () => Navigator.pop(ctx, name),
              ),
          ],
        ),
      ),
    );
    if (friend != null && context.mounted) {
      message(
        context,
        'Demo share of ${post.author}’s post with $friend confirmed.',
      );
    }
  }

  @override
  Widget build(BuildContext context) => ContentWidth(
    child: ListView.separated(
      key: const PageStorageKey('feed'),
      padding: const EdgeInsets.fromLTRB(
        Design.inset,
        Design.gap,
        Design.inset,
        96,
      ),
      itemCount: repository.posts.length,
      separatorBuilder: (_, _) => const SizedBox(height: Design.inset),
      itemBuilder: (context, i) {
        final p = repository.posts[i];
        return DemoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                leading: CircleAvatar(
                  child: Text(p.author.characters.first.toUpperCase()),
                ),
                title: Text(p.author),
              ),
              AspectRatio(
                aspectRatio: 1.6,
                child: Image(
                  image: p.image.startsWith('assets/')
                      ? AssetImage(p.image)
                      : FileImage(repository.file(p.image)) as ImageProvider,
                  semanticLabel: 'Image posted by ${p.author}',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const Center(child: Text('Image unavailable')),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Design.inset,
                  Design.inset,
                  Design.inset,
                  0,
                ),
                child: Text(p.caption),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Design.gap),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: p.liked ? 'Unlike' : 'Like',
                      icon: Icon(p.liked ? Design.liked : Design.like),
                      onPressed: () async {
                        try {
                          await repository.toggleLike(p.id);
                        } catch (_) {
                          if (context.mounted) {
                            message(
                              context,
                              'Could not save your like. Try again.',
                            );
                          }
                        }
                      },
                    ),
                    Text('${p.likes} likes'),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Share with a demo friend',
                      icon: const Icon(Design.share),
                      onPressed: () => share(context, p),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
