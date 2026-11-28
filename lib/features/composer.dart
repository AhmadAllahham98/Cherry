import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../data/catalog.dart';
import '../data/repository.dart';

class Composer extends StatefulWidget {
  const Composer(this.repository, {this.recovered, super.key});
  final CherryRepository repository;
  final String? recovered;
  @override
  State<Composer> createState() => _ComposerState();
}

class _ComposerState extends State<Composer> {
  final caption = TextEditingController();
  late String? selected = widget.recovered;
  late bool gallery = widget.recovered != null;
  bool busy = false;
  String? error;
  @override
  void dispose() {
    caption.dispose();
    super.dispose();
  }

  Future<void> pick() async {
    setState(() => busy = true);
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 2000,
        maxHeight: 2000,
      );
      if (image != null && mounted) {
        setState(() {
          selected = image.path;
          gallery = true;
          error = null;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => error =
              'Could not open that image. Try again or choose a sample.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> publish() async {
    if (selected == null || caption.text.trim().isEmpty) {
      setState(() => error = 'Choose an image and add a caption.');
      return;
    }
    setState(() => busy = true);
    try {
      await widget.repository.publish(
        caption.text,
        selected!,
        gallery: gallery,
      );
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error = 'Could not save the post. Choose an image and try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy,
    child: Scaffold(
      appBar: AppBar(
        leading: CloseButton(
          onPressed: busy ? null : () => Navigator.pop(context),
        ),
        title: const Text('Create post'),
      ),
      body: SafeArea(
        child: ContentWidth(
          child: ListView(
            padding: const EdgeInsets.all(Design.inset),
            children: [
              OutlinedButton.icon(
                onPressed: busy ? null : pick,
                icon: const Icon(Design.gallery),
                label: const Text('Choose from gallery'),
              ),
              const SizedBox(height: Design.inset),
              Text(
                'Bundled samples',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Wrap(
                spacing: Design.gap,
                children: [
                  for (final sample in samples)
                    ChoiceChip(
                      label: Text(sample.title),
                      selected: selected == sample.image,
                      onSelected: busy
                          ? null
                          : (_) => setState(() {
                              selected = sample.image;
                              gallery = false;
                              error = null;
                            }),
                    ),
                ],
              ),
              if (selected != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Design.gap),
                  child: AspectRatio(
                    aspectRatio: 2,
                    child: Image(
                      image: gallery
                          ? FileImage(File(selected!))
                          : AssetImage(selected!) as ImageProvider,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Center(
                        child: Text('Image preview unavailable'),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: Design.inset),
              TextField(
                controller: caption,
                enabled: !busy,
                minLines: 2,
                maxLines: 5,
                maxLength: 500,
                decoration: const InputDecoration(labelText: 'Caption'),
              ),
              if (error != null)
                Text(
                  error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ActionButton('Publish', busy ? null : publish),
            ],
          ),
        ),
      ),
    ),
  );
}
