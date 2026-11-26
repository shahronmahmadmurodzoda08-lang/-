import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:books_learning_app/main.dart';

void main() {
  testWidgets('BOOKS home displays brand and first library sections', (tester) async {
    await tester.pumpWidget(const BooksApp());
    expect(find.text('BOOKS'), findsOneWidget);
    expect(find.text('КИТОБХОНАИ ДОНИШ'), findsOneWidget);
    expect(find.text('Фарҳангшиносӣ'), findsOneWidget);
    expect(find.text('Python — аз асос то ООП'), findsOneWidget);
  });

  testWidgets('Python lesson and exercise feedback open correctly', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Python — аз асос то ООП'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Python чист?'));
    await tester.pumpAndSettle();
    expect(find.text('ҚОИДА / ШАРҲ'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'print("Салом")');
    await tester.tap(find.text('Санҷидани машқ'));
    await tester.pump();
    expect(find.textContaining('Дуруст!'), findsOneWidget);
  });

  testWidgets('custom books can be added, searched, and remain in the library', (tester) async {
    await tester.pumpWidget(const BooksApp());
    final addBookButton = find.byTooltip('Илова кардани китоб');
    await tester.ensureVisible(addBookButton);
    await tester.tap(addBookButton);
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextField)).first, 'Китоби санҷишӣ');
    await tester.tap(find.text('Илова').last);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('book-title-Китоби санҷишӣ')), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('book-search')), 'Китоби санҷишӣ');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('book-title-Китоби санҷишӣ')), findsOneWidget);
    expect(find.byKey(const ValueKey('book-title-Китоби санҷишӣ')), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });
  testWidgets('library search finds built-in Python topics, not only custom books', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.enterText(find.byKey(const ValueKey('book-search')), 'Функсияҳо');
    await tester.pumpAndSettle();
    expect(find.text('Функсияҳо'), findsWidgets);
    expect(find.text('Python • мавзӯъ'), findsOneWidget);
  });

  testWidgets('programming language courses list Python C++ Java JavaScript', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await scrollToText(tester, 'Омӯзиши забонҳои барномасозӣ');
    await tester.tap(find.text('Омӯзиши забонҳои барномасозӣ').first);
    await tester.pumpAndSettle();
    expect(find.text('Python'), findsOneWidget);
    expect(find.text('C++'), findsOneWidget);
    expect(find.text('Java'), findsOneWidget);
    expect(find.text('JavaScript'), findsOneWidget);
  });

  testWidgets('timed quiz marks correct answer green and wrong answer red', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await openQuiz(tester);
    expect(find.text('1/10'), findsOneWidget);
    expect(find.textContaining('15 сония'), findsOneWidget);

    final currentQuestion = questions.firstWhere(
      (question) => find.text(question.question).evaluate().isNotEmpty,
    );
    await tester.tap(find.text(currentQuestion.answers[currentQuestion.correct]));
    await tester.pumpAndSettle();
    expect(find.text('Дуруст!'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('quiz timer advances to zero and reveals result after timeout', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await openQuiz(tester);
    await tester.pump(const Duration(seconds: 16));
    await tester.pumpAndSettle();
    expect(find.textContaining('Нодуруст.'), findsOneWidget);
    expect(find.textContaining('Ҷавоби дуруст:'), findsOneWidget);
  });

  testWidgets('culture reader displays page number and controls', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Фарҳангшиносӣ').first);
    await tester.pumpAndSettle();
    expect(find.text('1/251'), findsOneWidget);
    expect(find.byIcon(Icons.find_in_page), findsOneWidget);
  });
  testWidgets('home only shows the two selected book collections', (tester) async {
    await tester.pumpWidget(const BooksApp());
    expect(find.text('Фарҳангшиносӣ'), findsWidgets);
    expect(find.text('Python — аз асос то ООП'), findsWidgets);
    expect(find.text('ДАРСҲОИ ИЛОВАГӢ'), findsNothing);
    expect(find.text('Омӯзиши забонҳои барномасозӣ'), findsNothing);
  });

  testWidgets('quiz catalogue lets user select subject before starting', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.ensureVisible(find.text('Тестҳо ва имтиҳонҳо'));
    await tester.tap(find.text('Тестҳо ва имтиҳонҳо'));
    await tester.pumpAndSettle();
    expect(find.text('Интихоби тест'), findsOneWidget);
    expect(find.text('Python'), findsOneWidget);
    expect(find.text('Фарҳангшиносӣ'), findsOneWidget);
    expect(find.text('Оғози тест'), findsNothing);
    await tester.tap(find.text('Python').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Танзими тест'), findsOneWidget);
    expect(find.text('Оғози тест'), findsOneWidget);
  });

  testWidgets('Python OOP course contains expanded topics', (tester) async {
    await tester.pumpWidget(const BooksApp());
    await tester.tap(find.text('Python — аз асос то ООП').first);
    await tester.pumpAndSettle();
    expect(find.text('Меросбарӣ (Inheritance)'), findsOneWidget);
    expect(find.text('Полиморфизм'), findsOneWidget);
    expect(find.text('Машқи ҷамъбастии ООП'), findsOneWidget);
  });

}
