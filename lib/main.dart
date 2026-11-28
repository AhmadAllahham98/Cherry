import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/shell.dart';
import 'app/theme.dart';
import 'data/repository.dart';
import 'features/onboarding.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Bootstrap());
}

class Bootstrap extends StatefulWidget {
  const Bootstrap({super.key});
  @override
  State<Bootstrap> createState() => _BootstrapState();
}

class _BootstrapState extends State<Bootstrap> {
  Future<CherryRepository> open() async {
    final prefs = await SharedPreferences.getInstance();
    final documents = await getApplicationDocumentsDirectory();
    return CherryRepository(prefs, Directory('${documents.path}/cherry-media'))
      ..load();
  }

  late Future<CherryRepository> loading = open();
  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: loading,
    builder: (context, snapshot) {
      if (snapshot.hasData) return CherryApp(repository: snapshot.requireData);
      return MaterialApp(
        theme: Design.theme(),
        home: Scaffold(
          body: Center(
            child: snapshot.hasError
                ? ActionButton(
                    'Retry opening Cherry',
                    () => setState(() => loading = open()),
                  )
                : const CircularProgressIndicator(),
          ),
        ),
      );
    },
  );
}

class CherryApp extends StatelessWidget {
  const CherryApp({super.key, required this.repository});
  final CherryRepository repository;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Cherry',
    debugShowCheckedModeBanner: false,
    theme: Design.theme(),
    home: ListenableBuilder(
      listenable: repository,
      builder: (context, _) => repository.name == null
          ? Onboarding(repository)
          : AppShell(repository),
    ),
  );
}
