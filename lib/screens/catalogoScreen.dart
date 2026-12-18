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
    'Estrenos',
    'Terror',
    'Populares',
    'Tendencias',
    'Nuevas llegadas',
  ];
  String categoria = 'Cartelera';

  // Estrenos en cines de Guayaquil al 17/12/2026.
  final peliculas = [
    {
      'titulo': 'Avengers: Doomsday',
      'categoria': 'Estrenos',
      'datos': 'Superhéroes · 2026',
      'portada': 'https://multicines-media-prod.x-mart.io/media/entity/get/FilmPosterGraphic/HO00001691.webp',
      'descripcion': 'Los Vengadores unen fuerzas con los Cuatro Fantásticos y los X-Men para enfrentarse al Doctor Doom.',
    },
    {
      'titulo': 'Duna: Parte tres',
      'categoria': 'Estrenos',
      'datos': 'Ciencia ficción · 2026',
      'portada': 'https://supercines.dspimagenes.com/MovieImages/20261027Mov005/XXHDPI.jpg',
      'descripcion': 'Paul Atreides enfrenta las consecuencias de su ascenso al poder mientras sus enemigos conspiran contra el imperio.',
    },
    {
      'titulo': 'El conjuro',
      'categoria': 'Terror',
      'datos': 'Terror · 2013',
      'portada': 'https://images.metahub.space/poster/small/tt1457767/img',
      'descripcion': 'Ed y Lorraine Warren investigan los sucesos que atormentan a una familia en una granja de Rhode Island.',
    },
    {
      'titulo': 'It (Eso)',
      'categoria': 'Terror',
      'datos': 'Terror · 2017',
      'portada': 'https://images.metahub.space/poster/small/tt1396484/img',
      'descripcion': 'Tras una serie de desapariciones en Derry, un grupo de amigos descubre que sus peores miedos tienen un origen común.',
    },
    {
      'titulo': 'Un lugar en silencio',
      'categoria': 'Terror',
      'datos': 'Terror · 2018',
      'portada': 'https://images.metahub.space/poster/small/tt6644200/img',
      'descripcion': 'Una familia aprende a vivir en silencio para sobrevivir a criaturas que cazan guiándose por el sonido.',
    },
    {
      'titulo': '¡Huye!',
      'categoria': 'Terror',
      'datos': 'Terror · 2017',
      'portada': 'https://images.metahub.space/poster/small/tt5052448/img',
      'descripcion': 'Chris visita por primera vez a la familia de su novia y empieza a sospechar que su cordial bienvenida oculta algo inquietante.',
    },
    {
      'titulo': 'El legado del diablo',
      'categoria': 'Terror',
      'datos': 'Terror · 2018',
      'portada': 'https://images.metahub.space/poster/small/tt7784604/img',
      'descripcion': 'Tras la muerte de su madre, Annie descubre secretos familiares que amenazan a sus hijos.',
    },
    {
      'titulo': 'Sonríe',
      'categoria': 'Terror',
      'datos': 'Terror · 2022',
      'portada': 'https://images.metahub.space/poster/small/tt15474916/img',
      'descripcion': 'Una psiquiatra intenta descubrir por qué una sonrisa aterradora la persigue después de presenciar una muerte.',
    },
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
        pelicula['portada']!.startsWith('https://')
            ? pelicula['portada']!
            : 'https://image.tmdb.org/t/p/w342/${pelicula['portada']}.jpg',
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
    final color = tipo == 'Terror'
        ? const Color(0xFFAB2449)
        : tipo == 'Populares'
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
                        : tipo == 'Terror'
                        ? Icons.nights_stay_outlined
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
                          : tipo == 'Terror'
                          ? 'Terror'
                          : tipo == 'Estrenos'
                          ? 'Estreno'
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
