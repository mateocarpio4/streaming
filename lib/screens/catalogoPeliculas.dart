import 'package:material_ui/material_ui.dart';

class Catalogopeliculas extends StatefulWidget {
  const Catalogopeliculas({super.key});

  @override
  State<Catalogopeliculas> createState() => _CatalogoState();
}

class _CatalogoState extends State<Catalogopeliculas> {
  static const texto = Color(0xFFF8FAFC);
  static const secundario = Color(0xFFA1A1B5);
  static const superficie = Color(0xFF141725);
  static const acento = Color(0xFFA855F7);
  static const borde = Color(0xFF303348);
  final categorias = [
    'Cartelera',
    'Populares',
    'Tendencias',
    'Nuevas llegadas',
  ];
  String categoria = 'Cartelera';

  // Catálogo de ejemplo con portadas de TMDB.
  final peliculas = [
    {
      'titulo': 'Inception',
      'categoria': 'Populares',
      'datos': 'Ciencia ficción · 2010',
      'portada': 'oYuLEt3zVCKq57qu2F8dT7NIa6f',
      'descripcion': 'Cobb roba secretos mientras sus víctimas duermen. Para volver con sus hijos tendrá que hacer lo contrario e implantar una idea en la mente de un heredero.',
    },
    {
      'titulo': 'Interstellar',
      'categoria': 'Tendencias',
      'datos': 'Ciencia ficción · 2014',
      'portada': 'gEU2QniE6E77NI6lCU6MxlNBvIx',
      'descripcion': 'Cuando las cosechas empiezan a desaparecer, Cooper deja a su familia para buscar otro hogar para la humanidad al otro lado de un agujero de gusano.',
    },
    {
      'titulo': 'El Padrino',
      'categoria': 'Populares',
      'datos': 'Drama · 1972',
      'portada': '3bhkrj58Vtu7enYsRolD1fZdja1',
      'descripcion': 'Michael Corleone quería mantenerse al margen del negocio familiar. Un atentado contra su padre lo arrastra a una disputa por el poder en Nueva York.',
    },
    {
      'titulo': 'Duna: Parte dos',
      'categoria': 'Nuevas llegadas',
      'datos': 'Aventura · 2024',
      'portada': '1pdfLvkbY9ohJlCjQH2CZjjYVvJ',
      'descripcion': 'Paul se une a Chani y a los fremen en el desierto de Arrakis. Mientras busca vengar a su familia, sus visiones le advierten del precio de la victoria.',
    },
    {
      'titulo': 'Pulp Fiction',
      'categoria': 'Tendencias',
      'datos': 'Crimen · 1994',
      'portada': 'd5iIlFn5s0ImszYzBPb8JPIfbXD',
      'descripcion': 'Dos sicarios, un boxeador y una pareja de asaltantes toman decisiones que cruzan sus caminos en Los Ángeles de formas inesperadas.',
    },
    {
      'titulo': 'El caballero de la noche',
      'categoria': 'Nuevas llegadas',
      'datos': 'Acción · 2008',
      'portada': 'qJ2tW6WMUDux911r6m7haRef0WH',
      'descripcion': 'Batman, Gordon y Harvey Dent intentan acabar con el crimen organizado en Ciudad Gótica. La llegada del Joker pone a prueba su alianza.',
    },
  ];

  Widget portada(Map<String, String> pelicula, double ancho) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        'https://image.tmdb.org/t/p/w342/${pelicula['portada']}.jpg',
        width: ancho,
        height: ancho * 1.5,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: ancho,
          height: ancho * 1.5,
          color: const Color(0xFF4C1D95),
          child: const Icon(Icons.movie_outlined, color: texto, size: 36),
        ),
      ),
    );
  }

  void detalles(Map<String, String> pelicula) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: superficie,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          pelicula['titulo']!,
          style: const TextStyle(color: texto, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              portada(pelicula, 150),
              const SizedBox(height: 12),
              Text(
                pelicula['datos']!,
                style: const TextStyle(color: secundario),
              ),
              const SizedBox(height: 12),
              Text(
                pelicula['descripcion']!,
                style: const TextStyle(color: texto, height: 1.5),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar', style: TextStyle(color: texto)),
          ),
        ],
      ),
    );
  }

  Widget tarjeta(Map<String, String> pelicula, double ancho) {
    final tipo = pelicula['categoria']!;
    final color = tipo == 'Populares'
        ? const Color(0xFF7C3AED)
        : tipo == 'Tendencias'
        ? const Color(0xFFAD317B)
        : const Color(0xFF4C1D95);
    return SizedBox(
      width: ancho,
      child: InkWell(
        onTap: () => detalles(pelicula),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [acento, color],
                ),
              ),
              child: portada(pelicula, ancho - 4),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tipo == 'Populares'
                        ? Icons.star_rounded
                        : tipo == 'Tendencias'
                        ? Icons.trending_up
                        : Icons.new_releases_outlined,
                    color: texto,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      tipo == 'Tendencias'
                          ? 'Tendencia'
                          : tipo == 'Populares'
                          ? 'Popular'
                          : 'Nueva',
                      style: const TextStyle(
                        color: texto,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              pelicula['datos']!,
              style: const TextStyle(color: secundario, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              pelicula['titulo']!,
              style: const TextStyle(
                color: texto,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lista = peliculas.where(
      (p) => categoria == 'Cartelera' || p['categoria'] == categoria,
    );
    return Column(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4C1D95), Color(0xFF141725), Color(0xFF090B14)],
            ),
            border: Border(bottom: BorderSide(color: borde)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.filter_alt_outlined, color: texto, size: 20),
                for (final nombre in categorias)
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 3,
                          color: categoria == nombre
                              ? acento
                              : Colors.transparent,
                        ),
                      ),
                    ),
                    child: TextButton(
                      onPressed: () => setState(() => categoria = nombre),
                      child: Text(
                        nombre,
                        style: TextStyle(
                          color: categoria == nombre
                              ? texto
                              : const Color(0xFFD8D4EA),
                          fontWeight: categoria == nombre
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, limites) {
              final ancho = ((limites.maxWidth - 48) / 2)
                  .clamp(1.0, 230.0)
                  .toDouble();
              return ListView(
                key: ValueKey(categoria),
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 36),
                children: [
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 28,
                    children: [
                      for (final pelicula in lista) tarjeta(pelicula, ancho),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
