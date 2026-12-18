import 'package:material_ui/material_ui.dart';

import '../screens/catalogoScreen.dart';
import '../screens/inicioScreen.dart';
import '../screens/registroScreen.dart';

import '../screens/reproductorScreen.dart';

const fondo = Color(0xFF090B14);
const texto = Color(0xFFF8FAFC);
const _acento = Color(0xFFA855F7);

enum Seccion {
  inicio('Inicio', Icons.home_outlined, Inicio(), '/'),
  peliculas('Películas', Icons.movie_outlined, Catalogopeliculas(), '/peliculas'),
  reproduccion('Reproducción', Icons.play_circle_outline, ReproductorScreen(), '/reproduccion'),
  registro('Registro', Icons.person_add_outlined, RegistroScreen(), '/registro');

  Seccion(this.titulo, this.icono, this.pantalla, this.ruta);

  final String titulo;
  final IconData icono;
  final Widget pantalla;
  final String ruta;
}

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    super.key,
    required this.actual,
    required this.onSeleccionar,
  });

  final Seccion actual;
  final ValueChanged<Seccion> onSeleccionar;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: fondo,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFF303348)),
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [Color(0xFF141725), Color(0xFF4C1D95)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/logo.png',
                    width: 180,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Tu reserva exclusiva de películas',
                    style: TextStyle(color: Color(0xFFA1A1B5), fontSize: 12),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Menú',
              style: TextStyle(
                color: texto,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            for (final seccion in Seccion.values)
              Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: ListTile(
                  selected: actual == seccion,
                  selectedTileColor: Color(0xFF7C3AED),
                  tileColor: Color(0xFF141725),
                  selectedColor: texto,
                  iconColor: _acento,
                  textColor: texto,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: actual == seccion ? _acento : Color(0xFF303348),
                    ),
                  ),
                  leading: Icon(seccion.icono),
                  title: Text(
                    seccion.titulo,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    if (actual != seccion) onSeleccionar(seccion);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
