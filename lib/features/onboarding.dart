import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../data/repository.dart';

class Onboarding extends StatefulWidget {
  const Onboarding(this.repository, {super.key});
  final CherryRepository repository;
  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final alias = TextEditingController();
  bool adult = false, eligible = false, verify = false, busy = false;
  @override
  void dispose() {
    alias.dispose();
    super.dispose();
  }

  Future<void> approve() async {
    setState(() => busy = true);
    try {
      await widget.repository.approve(
        alias.text,
        adult: adult,
        eligible: eligible,
      );
    } catch (_) {
      if (mounted) {
        setState(() => busy = false);
        message(context, 'Could not save your demo profile. Try again.');
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Cherry'),
      leading: verify
          ? BackButton(
              onPressed: busy ? null : () => setState(() => verify = false),
            )
          : null,
    ),
    body: SafeArea(
      child: ContentWidth(
        child: ListView(
          padding: const EdgeInsets.all(Design.space),
          children: [
            Text(
              verify ? 'Demo ID verification' : 'Join the demo',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Design.inset),
            if (!verify) ...[
              const Text(
                'Explore a community demo for adult Muslim women. Choose a fictional name for your posts.',
              ),
              const SizedBox(height: Design.space),
              TextField(
                controller: alias,
                maxLength: 40,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(labelText: 'Demo name'),
              ),
              CheckboxListTile(
                value: adult,
                title: const Text('I am 18 or older'),
                onChanged: (v) => setState(() => adult = v ?? false),
              ),
              CheckboxListTile(
                value: eligible,
                title: const Text('I self-identify as a Muslim woman'),
                onChanged: (v) => setState(() => eligible = v ?? false),
              ),
              const SizedBox(height: Design.inset),
              ActionButton(
                'Continue',
                adult && eligible && alias.text.trim().isNotEmpty
                    ? () {
                        FocusScope.of(context).unfocus();
                        setState(() => verify = true);
                      }
                    : null,
              ),
            ] else ...[
              const Text(
                'This simulated check approves your fictional profile on this device. No identity document is collected. Community eligibility is self-attested.',
              ),
              const SizedBox(height: Design.space),
              ActionButton('Simulate approval', busy ? null : approve),
            ],
          ],
        ),
      ),
    ),
  );
}
