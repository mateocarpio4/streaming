import 'package:material_ui/material_ui.dart';

import 'navigations/myDrawer.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        for (final seccion in Seccion.values)
          seccion.ruta: (context) => PantallaPrincipal(actual: seccion),
      },
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key, required this.actual});

  final Seccion actual;
  @override
  Widget build(BuildContext context) {
    final enInicio = actual == Seccion.inicio;
    return Scaffold(
      extendBodyBehindAppBar: enInicio,
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: enInicio ? Colors.transparent : fondo,
        foregroundColor: texto,
        actions: [if (Navigator.canPop(context)) const BackButton()],
        title: Text(
          actual.titulo,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: MyDrawer(
        actual: actual,
        onSeleccionar: (seccion) {
          if (seccion == Seccion.inicio) {
            Navigator.popUntil(context, (ruta) => ruta.isFirst);
          } else if (enInicio) {
            Navigator.pushNamed(context, seccion.ruta);
          } else {
            Navigator.pushReplacementNamed(context, seccion.ruta);
          }
        },
      ),
      body: actual.pantalla,
    );
  }
}
