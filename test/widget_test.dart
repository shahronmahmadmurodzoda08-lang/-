import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:books_learning_app/main.dart';

void main() {
  testWidgets('BOOKS home shows the two core books and hides extra course menu', (tester) async {
    await tester.pumpWidget(const BooksApp());
    expect(find.text('BOOKS'), findsOneWidget);
    expect(find.text('КИТОБХОНАИ ДОНИШ'), findsOneWidget);
    expect(find.text('Фарҳангшиносӣ'), findsWidgets);
    expect(find.text('Python — аз асос то ООП'), findsWidgets);
    expect(find.text('ДАРСҲОИ ИЛОВАГӢ'), findsNothing);
    expect(find.text('Омӯзиши забонҳои барномасозӣ'), findsNothing);
  });

  testWidgets('Python OOP book opens lessons through inheritance and polymorphism', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Python — аз асос то ООП').first);
    await tester.pumpAndSettle();
    expect(find.text('Python чист?'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Меросбарӣ (Inheritance)'), 400, scrollable: find.byType(Scrollable).first);
    expect(find.text('Меросбарӣ (Inheritance)'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Полиморфизм'), 400, scrollable: find.byType(Scrollable).first);
    expect(find.text('Полиморфизм'), findsOneWidget);
  });

  testWidgets('quiz catalogue requires learner to choose a book before quiz', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.ensureVisible(find.text('Тестҳо ва имтиҳонҳо'));
    await tester.tap(find.text('Тестҳо ва имтиҳонҳо'));
    await tester.pumpAndSettle();
    expect(find.text('Интихоби тест'), findsOneWidget);
    expect(find.text('Оғози тест'), findsNothing);
    expect(find.text('Python'), findsOneWidget);
    expect(find.text('Фарҳангшиносӣ'), findsOneWidget);
    await tester.tap(find.text('Python').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Танзими тест'), findsOneWidget);
    expect(find.text('Оғози тест'), findsOneWidget);
  });

  testWidgets('Python lesson explains rule, example and task', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Python — аз асос то ООП').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Python чист?'));
    await tester.pumpAndSettle();
    expect(find.text('ҚОИДА / ШАРҲ'), findsOneWidget);
    expect(find.text('МИСОЛ'), findsOneWidget);
    expect(find.text('МАШҚ'), findsOneWidget);
  });

  testWidgets('culture reader opens at page one', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Фарҳангшиносӣ').first);
    await tester.pumpAndSettle();
    expect(find.text('1/251'), findsOneWidget);
    expect(find.byIcon(Icons.find_in_page), findsOneWidget);
  });

  testWidgets('custom book form opens from visible add button', (tester) async {
    await tester.pumpWidget(const BooksApp());
    final add = find.byTooltip('Илова кардани китоб');
    await tester.ensureVisible(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(find.text('Илова кардани китоб'), findsWidgets);
    expect(find.text('Номи китоб *'), findsOneWidget);
  });

  testWidgets('search finds Python lesson topics', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.enterText(find.byKey(const ValueKey('book-search')), 'Меросбарӣ');
    await tester.pumpAndSettle();
    expect(find.text('Меросбарӣ (Inheritance)'), findsOneWidget);
    expect(find.text('Python • мавзӯъ'), findsWidgets);
    expect(find.text('НАТИҶАИ ҶУСТУҶӮ'), findsNothing);
  });
}
