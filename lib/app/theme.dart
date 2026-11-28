import 'package:material_ui/material_ui.dart';

abstract final class Design {
  static const gap = 8.0, inset = 16.0, space = 24.0, radius = 16.0;
  static const width = 620.0;
  static const berry = Color(0xff8c0335);
  static const pink = Color(0xfff2b3d6);
  static const cream = Color(0xff191217);
  static const surface = Color(0xff2a1e25);
  static const ink = Color(0xffffedf3);
  static const muted = Color(0xffd2bdc7);
  static const border = Color(0xff60444f);
  static const white = Color(0xffffffff);
  static const feed = Icons.view_stream_outlined,
      shorts = Icons.slideshow_outlined,
      store = Icons.storefront_outlined,
      blogs = Icons.menu_book_outlined,
      profile = Icons.account_circle_outlined,
      create = Icons.add,
      like = Icons.favorite_border,
      liked = Icons.favorite,
      share = Icons.send_outlined,
      gallery = Icons.photo_library_outlined,
      detail = Icons.chevron_right,
      pause = Icons.pause,
      play = Icons.play_arrow;
  static ThemeData theme() {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    );
    const pill = StadiumBorder();
    const body = TextStyle(
      fontFamily: 'DM Sans',
      color: ink,
      fontSize: 16,
      height: 1.5,
    );
    const display = TextStyle(
      fontFamily: 'Fraunces',
      color: ink,
      fontWeight: FontWeight.bold,
    );
    final scheme =
        ColorScheme.fromSeed(
          seedColor: berry,
          brightness: Brightness.dark,
        ).copyWith(
          primary: pink,
          onPrimary: cream,
          secondary: pink,
          onSecondary: cream,
          secondaryContainer: berry,
          onSecondaryContainer: white,
          surface: cream,
          surfaceContainerHighest: surface,
          onSurface: ink,
          onSurfaceVariant: muted,
          outline: border,
          outlineVariant: border,
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: cream,
      fontFamily: 'DM Sans',
      textTheme: const TextTheme(
        displayLarge: display,
        displayMedium: display,
        displaySmall: display,
        headlineLarge: display,
        headlineMedium: display,
        headlineSmall: display,
        titleLarge: display,
        bodyLarge: body,
        bodyMedium: body,
        labelLarge: TextStyle(
          fontFamily: 'DM Sans',
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: pink,
        titleTextStyle: TextStyle(
          fontFamily: 'Fraunces',
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: pink,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surface,
        shape: shape,
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: pill,
          backgroundColor: berry,
          foregroundColor: white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ink,
          side: const BorderSide(color: border),
          shape: pill,
          minimumSize: const Size(0, 48),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: berry,
        foregroundColor: white,
        shape: StadiumBorder(),
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: berry,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            fontFamily: 'DM Sans',
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: ink,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(backgroundColor: surface, shape: shape),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: berry,
        side: const BorderSide(color: border),
        shape: pill,
        labelStyle: const TextStyle(
          fontFamily: 'DM Sans',
          color: ink,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: Design.width),
      child: child,
    ),
  );
}

class DemoCard extends StatelessWidget {
  const DemoCard({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) =>
      Card(margin: EdgeInsets.zero, child: child);
}

class ActionButton extends StatelessWidget {
  const ActionButton(this.label, this.press, {super.key});
  final String label;
  final VoidCallback? press;
  @override
  Widget build(BuildContext context) =>
      FilledButton(onPressed: press, child: Text(label));
}

void message(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
