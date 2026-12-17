import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:streaming/screens/catalogoPeliculas.dart';

void main() {
  testWidgets('El catálogo permite desplazarse, filtrar y ver detalles', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Catalogopeliculas())),
    );
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.byType(Image).first).dy,
      tester.getTopLeft(find.byType(Image).at(1)).dy,
    );
    await tester.tap(find.text('Estrenos'));
    await tester.pumpAndSettle();
    expect(find.text('Avengers: Doomsday'), findsOneWidget);
    expect(find.text('Duna: Parte tres'), findsOneWidget);
    await tester.ensureVisible(find.widgetWithText(TextButton, 'Terror'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Terror'));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNWidgets(6));
    await tester.drag(find.byType(ListView), const Offset(0, -950));
    await tester.pumpAndSettle();
    expect(find.text('Sonríe').hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.widgetWithText(TextButton, 'Populares'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Populares'));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNWidgets(2));
    expect(find.text('Interstellar'), findsNothing);
    await tester.tap(find.text('Inception'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}

