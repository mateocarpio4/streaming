import 'package:material_ui/material_ui.dart';

import '../screens/catalogoPeliculas.dart';
import '../screens/inicio.dart';
import '../screens/registro.dart';

import '../screens/reproduccionPeliculas.dart';

const fondo = Color(0xFF090B14);
const texto = Color(0xFFF8FAFC);
const _acento = Color(0xFFA855F7);

enum Seccion {
  inicio('/', 'Inicio', Icons.home_outlined, Inicio()),
  peliculas(
    '/catalogo',
    'Películas',
    Icons.movie_outlined,
    Catalogopeliculas(),
  ),
  reproduccion(
    '/reproduccion',
    'Reproducción',
    Icons.play_circle_outline,
    Reproduccionpeliculas(),
  ),
  registro('/registro', 'Registro', Icons.person_add_outlined, Registro());

  const Seccion(this.ruta, this.titulo, this.icono, this.pantalla);
  final String ruta;
  final String titulo;
  final IconData icono;
  final Widget pantalla;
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
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF303348)),
                gradient: const LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [Color(0xFF141725), Color(0xFF4C1D95)],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.play_arrow_outlined, color: _acento, size: 40),
                      Flexible(
                        child: Text.rich(
                          TextSpan(
                            text: 'Cine',
                            children: [
                              TextSpan(
                                text: 'App',
                                style: TextStyle(color: _acento),
                              ),
                            ],
                          ),
                          style: TextStyle(
                            color: texto,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Descubre, busca y disfruta',
                    style: TextStyle(color: Color(0xFFA1A1B5), fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Menú',
              style: TextStyle(
                color: texto,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            for (final seccion in Seccion.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  selected: actual == seccion,
                  selectedTileColor: const Color(0xFF7C3AED),
                  tileColor: const Color(0xFF141725),
                  selectedColor: texto,
                  iconColor: _acento,
                  textColor: texto,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: actual == seccion
                          ? _acento
                          : const Color(0xFF303348),
                    ),
                  ),
                  leading: Icon(seccion.icono),
                  title: Text(
                    seccion.titulo,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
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
