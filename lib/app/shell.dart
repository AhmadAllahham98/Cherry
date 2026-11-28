import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/repository.dart';
import '../features/feed.dart';
import '../features/composer.dart';
import '../features/catalog_views.dart';
import '../features/shorts.dart';
import 'theme.dart';

class AppShell extends StatefulWidget {
  const AppShell(this.repository, {super.key});
  final CherryRepository repository;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int tab = 0, feedRevision = 0;
  bool profileOpen = false;
  static const tabs = ['Feed', 'Shorts', 'Store', 'Blogs'];
  @override
  void initState() {
    super.initState();
    recoverPicker();
  }

  Future<void> recoverPicker() async {
    try {
      final result = await ImagePicker().retrieveLostData();
      final files = result.files;
      if (!mounted || result.isEmpty) return;
      if (files != null && files.isNotEmpty) {
        await compose(files.first.path);
      } else {
        message(
          context,
          'Gallery selection interrupted. Choose your image again.',
        );
      }
    } catch (_) {
      /* A platform without picker recovery can still use bundled samples. */
    }
  }

  Future<void> compose([String? recovered]) async {
    final posted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => Composer(widget.repository, recovered: recovered),
      ),
    );
    if (posted == true && mounted) {
      setState(() {
        tab = 0;
        feedRevision++;
      });
      message(context, 'Post published');
    }
  }

  Future<void> profile() async {
    setState(() => profileOpen = true);
    try {
      final action = await showModalBottomSheet<String>(
        context: context,
        showDragHandle: true,
        builder: (ctx) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: Text(widget.repository.name ?? ''),
                subtitle: const Text('Demo-approved profile · This device'),
              ),
              ListTile(
                title: const Text('Sign out'),
                subtitle: const Text('Keep the feed on this device'),
                onTap: () => Navigator.pop(ctx, 'out'),
              ),
              ListTile(
                title: const Text('Reset demo'),
                subtitle: const Text(
                  'Remove local posts, images, likes and profile',
                ),
                onTap: () => Navigator.pop(ctx, 'reset'),
              ),
            ],
          ),
        ),
      );
      if (action == null || !mounted) return;
      if (action == 'out') {
        await widget.repository.signOut();
        return;
      }
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Reset this demo?'),
          content: const Text(
            'Your demo profile and posts will be removed, and the sample feed will be restored.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Reset'),
            ),
          ],
        ),
      );
      if (confirm == true) await widget.repository.reset();
    } catch (_) {
      if (mounted) {
        message(context, 'Could not finish updating this device. Try again.');
      }
    } finally {
      if (mounted) setState(() => profileOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(tabs[tab]),
      actions: [
        IconButton(
          tooltip: 'Profile',
          icon: const Icon(Design.profile),
          onPressed: profile,
        ),
      ],
    ),
    body: SafeArea(
      child: switch (tab) {
        0 => Feed(widget.repository, key: PageStorageKey(feedRevision)),
        1 => profileOpen ? const SizedBox.shrink() : const Shorts(),
        2 => const Store(),
        _ => const Blogs(),
      },
    ),
    floatingActionButton: tab == 0
        ? FloatingActionButton.extended(
            onPressed: compose,
            icon: const Icon(Design.create),
            label: const Text('Create post'),
          )
        : null,
    bottomNavigationBar: NavigationBar(
      selectedIndex: tab,
      onDestinationSelected: (i) => setState(() => tab = i),
      destinations: [
        for (final (i, icon) in [
          Design.feed,
          Design.shorts,
          Design.store,
          Design.blogs,
        ].indexed)
          NavigationDestination(icon: Icon(icon), label: tabs[i]),
      ],
    ),
  );
}
