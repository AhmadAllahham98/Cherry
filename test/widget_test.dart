import 'dart:io';

import 'package:cherry/data/repository.dart';
import 'package:cherry/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Canceling a draft or reset preserves the feed', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final media = await tester.runAsync(
      () => Directory.systemTemp.createTemp('cherry-reset'),
    );
    final repo = CherryRepository(
      await SharedPreferences.getInstance(),
      media!,
    );
    addTearDown(() async {
      if (await media.exists()) await media.delete(recursive: true);
    });
    await repo.approve('Noor', adult: true, eligible: true);
    await repo.toggleLike('garden');
    await tester.pumpWidget(CherryApp(repository: repo));
    await tester.tap(find.text('Create post'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tea break'));
    await tester.enterText(find.byType(TextField), 'Unpublished draft');
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(repo.posts.length, 3);
    await tester.tap(find.byTooltip('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset demo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(repo.name, 'Noor');
    expect(repo.posts.first.liked, isTrue);
  });

  testWidgets(
    'A demo member can enter, publish, like, share, explore and sign out',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final repo = CherryRepository(
        await SharedPreferences.getInstance(),
        Directory('unused'),
      );
      await tester.pumpWidget(CherryApp(repository: repo));
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Continue'))
            .onPressed,
        isNull,
      );
      await tester.enterText(find.byType(TextField), 'Noor');
      await tester.tap(find.text('I am 18 or older'));
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Continue'))
            .onPressed,
        isNull,
      );
      await tester.tap(find.text('I self-identify as a Muslim woman'));
      await tester.pump();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Demo ID verification'), findsOneWidget);
      await tester.tap(find.text('Simulate approval'));
      await tester.pumpAndSettle();
      expect(find.text('Maryam'), findsOneWidget);
      await tester.tap(find.text('Create post'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Publish'));
      await tester.pump();
      expect(find.text('Choose an image and add a caption.'), findsOneWidget);
      await tester.tap(find.text('Field notes'));
      await tester.pump();
      await tester.enterText(find.byType(TextField), 'Today in the garden');
      await tester.scrollUntilVisible(
        find.text('Publish'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Publish'));
      await tester.pumpAndSettle();
      expect(find.text('Today in the garden'), findsOneWidget);
      await tester.drag(find.byType(ListView).first, const Offset(0, -180));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Like').first);
      await tester.pumpAndSettle();
      expect(repo.posts.first.likes, 1);
      await tester.tap(find.byTooltip('Share with a demo friend').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hana').last);
      await tester.pumpAndSettle();
      expect(find.textContaining('with Hana confirmed'), findsOneWidget);
      await tester.tap(find.text('Store'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bud vase'));
      await tester.pumpAndSettle();
      expect(find.text('Sample product · Display only'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Blogs'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Making room for tea'));
      await tester.pumpAndSettle();
      expect(find.text('By Hana'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign out'));
      await tester.pumpAndSettle();
      expect(find.text('Join the demo'), findsOneWidget);
    },
  );
}
