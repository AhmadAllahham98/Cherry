import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../app/theme.dart';
import '../data/catalog.dart';
import '../data/models.dart';

class Shorts extends StatefulWidget {
  const Shorts({super.key});
  @override
  State<Shorts> createState() => _ShortsState();
}

class _ShortsState extends State<Shorts> {
  int active = 0;
  @override
  Widget build(BuildContext context) => PageView.builder(
    scrollDirection: Axis.vertical,
    itemCount: shorts.length,
    onPageChanged: (page) => setState(() => active = page),
    itemBuilder: (context, i) {
      final clip = shorts[i];
      return ContentWidth(
        child: Padding(
          padding: const EdgeInsets.all(Design.inset),
          child: Column(
            children: [
              Expanded(
                child: i == active
                    ? _Player(clip, key: ValueKey(i))
                    : Image.asset(clip.poster),
              ),
              ListTile(
                title: Text(clip.title),
                trailing: Text('${i + 1} / ${shorts.length}'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _Player extends StatefulWidget {
  const _Player(this.clip, {super.key});
  final Short clip;
  @override
  State<_Player> createState() => _PlayerState();
}

class _PlayerState extends State<_Player> with WidgetsBindingObserver {
  late final video = VideoPlayerController.asset(widget.clip.video);
  bool ready = false, failed = false, wantsPlay = true;
  bool get foreground =>
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    initialize();
  }

  Future<void> initialize() async {
    try {
      await video.initialize();
      if (!mounted) return;
      await video.setLooping(true);
      if (!mounted) return;
      setState(() => ready = true);
      await sync();
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  Future<void> sync() async {
    if (!ready) return;
    try {
      if (wantsPlay && foreground) {
        await video.play();
      } else {
        await video.pause();
      }
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    sync();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    video.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final preview = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Image.asset(widget.clip.poster)),
        const Text('Preview only · Clip unavailable'),
      ],
    );
    if (failed) return preview;
    if (!ready) return const Center(child: CircularProgressIndicator());
    return ValueListenableBuilder(
      valueListenable: video,
      builder: (context, value, _) {
        if (value.hasError) return preview;
        return Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: value.aspectRatio,
                  child: VideoPlayer(video),
                ),
              ),
            ),
            IconButton(
              tooltip: wantsPlay ? 'Pause clip' : 'Play clip',
              icon: Icon(wantsPlay ? Design.pause : Design.play),
              onPressed: () {
                setState(() => wantsPlay = !wantsPlay);
                sync();
              },
            ),
          ],
        );
      },
    );
  }
}
