import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streaming/main.dart';
import 'package:streaming/navigations/myDrawer.dart';

void main() {
  testWidgets('Inicio centra la bienvenida y el formulario en el móvil', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MainApp());
    final arriba = tester.getTopLeft(find.byIcon(Icons.play_arrow_outlined));
    final abajo = tester.getBottomLeft(
      find.widgetWithText(OutlinedButton, 'Registrarse'),
    );
    expect((arriba.dy + abajo.dy) / 2, closeTo(457.5, 1));
    expect(tester.getCenter(find.byType(TextField).first).dx, closeTo(206, 1));
  });
  testWidgets('Inicio permite ir a Registro y volver al formulario', (
    tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    Future<void> pulsar(String nombre) async {
      await tester.ensureVisible(find.text(nombre));
      await tester.tap(find.text(nombre));
      await tester.pumpAndSettle();
    }

    final campos = find.byType(TextField);
    expect(campos, findsNWidgets(2));
    await pulsar('Registrarse');
    expect(find.text('Registro'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(campos.last).obscureText, isTrue);
    await pulsar('Iniciar sesión');
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    await tester.enterText(campos.first, 'cine@example.com');
    await pulsar('Iniciar sesión');
    expect(find.text('Ingresa tu contraseña.'), findsOneWidget);
    await tester.enterText(campos.last, 'prueba123');
    await pulsar('Iniciar sesión');
    expect(find.textContaining('servidor'), findsOneWidget);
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
