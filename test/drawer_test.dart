import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streaming/main.dart';
import 'package:streaming/navigations/myDrawer.dart';

void main() {
  testWidgets('Iniciar sesión muestra el aviso de disponibilidad', (
    tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.tap(find.text('Iniciar sesión'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
  testWidgets('La bienvenida abre Registro', (tester) async {
    await tester.pumpWidget(const MainApp());
    expect(find.text('¡Bienvenido a CineApp!'), findsOneWidget);
    await tester.tap(find.text('Registrarse'));
    await tester.pumpAndSettle();
    expect(find.text('Registro'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Registrarse'), findsOneWidget);
  });
  testWidgets('El menú cambia de pantalla y conserva la selección', (
    tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    var actual = Seccion.inicio;
    for (final destino in [...Seccion.values, Seccion.inicio]) {
      final scaffold = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffold.openDrawer();
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ListTile>(find.widgetWithText(ListTile, actual.titulo))
            .selected,
        isTrue,
      );
      await tester.tap(find.widgetWithText(ListTile, destino.titulo));
      await tester.pumpAndSettle();
      expect(scaffold.isDrawerOpen, isFalse);
      expect(find.byWidget(destino.pantalla), findsOneWidget);
      actual = destino;
    }
  });
}
