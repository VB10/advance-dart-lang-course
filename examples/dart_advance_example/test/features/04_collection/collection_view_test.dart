import 'package:dart_advance_example/features/04_collection/view/collection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('every page renders both screens', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CollectionView()));

    final pages = CollectionExamples().build();
    for (final (index, page) in pages.indexed) {
      expect(find.text(page.title), findsOneWidget);
      expect(find.text('${index + 1} / ${pages.length}'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('address page: crash vs add-address empty state', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CollectionView()));

    expect(find.text('Ödeme ekranı açılamadı'), findsOneWidget);
    expect(find.text('Adres ekle'), findsOneWidget);
  });

  testWidgets('each new card shows the broken and the working screen', (
    tester,
  ) async {
    final pages = CollectionExamples().build();
    Future<void> show(int page) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [pages[page].negative, pages[page].positive],
          ),
        ),
      ),
    );

    await show(1);
    expect(find.text('Sepete taşı (0)'), findsOneWidget);
    expect(find.text('Sepete taşı (1)'), findsOneWidget);

    await show(2);
    expect(find.text('Ürün sayfası açılamadı'), findsOneWidget);
    expect(find.text('İndirim'), findsOneWidget);

    await show(6);
    expect(find.text('Bio eklenmemiş'), findsOneWidget);
    expect(find.text('Kahve sever'), findsOneWidget);
  });
}
