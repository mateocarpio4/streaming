import 'package:material_ui/material_ui.dart';

import 'navigations/myDrawer.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  Seccion actual = Seccion.inicio;

  @override
  Widget build(BuildContext context) {
    final enInicio = actual == Seccion.inicio;
    return Scaffold(
      extendBodyBehindAppBar: enInicio,
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: enInicio ? Colors.transparent : fondo,
        foregroundColor: texto,
        title: Text(
          actual.titulo,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: MyDrawer(
        actual: actual,
        onSeleccionar: (seccion) => setState(() => actual = seccion),
      ),
      body: actual.pantalla,
    );
  }
}
