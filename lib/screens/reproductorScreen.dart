//STATELESS WIDGET

import 'package:material_ui/material_ui.dart';

// COLORES
const fondo = Color(0xFF090B14);
const fondoSecundario = Color(0xFF141725);
const texto = Color(0xFFF8FAFC);
const textoSecundario = Color(0xFFA1A1B5);
const acento = Color(0xFFA855F7);
const botonPrincipal = Color(0xFF7C3AED);
const borde = Color(0xFF303348);
const violetaOscuro = Color(0xFF4C1D95);

class ReproductorScreen extends StatelessWidget {
  const ReproductorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return cuerpoReproductor();
  }
}

//REPRODUCTOR
Widget cuerpoReproductor() {
  return SingleChildScrollView(
    child: Container(
      color: fondo,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Disfruta de una colección de películas exclusivas",
            style: TextStyle(color: textoSecundario, fontSize: 14, height: 1.5),
          ),
          SizedBox(height: 24),

          areaReproduccion(),
          SizedBox(height: 24),

          progreso(),
          SizedBox(height: 12),

          controles(),
          SizedBox(height: 15),

          informacion(),
          SizedBox(height: 24),

          acciones(),
        ],
      ),
    ),
  );
}

//REPRODUCCIÓN
Widget areaReproduccion() {
  return AspectRatio(
    aspectRatio: 16 / 9,
    child: Container(
      decoration: BoxDecoration(
        color: fondoSecundario,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borde),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: botonPrincipal,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.play_arrow_rounded, color: texto, size: 45),
          ),
        ],
      ),
    ),
  );
}

//BARRA DE PROGRESO
Widget progreso() {
  return Column(
    children: [
      LinearProgressIndicator(
        value: 0.35,
        minHeight: 5,
        backgroundColor: borde,
        color: acento,
        borderRadius: BorderRadius.circular(10),
      ),
      SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "00:35:00",
            style: TextStyle(color: textoSecundario, fontSize: 12),
          ),
          Text(
            "01:40:00",
            style: TextStyle(color: textoSecundario, fontSize: 12),
          ),
        ],
      ),
    ],
  );
}

// CONTROLES DE REPRODUCCIÓN
Widget controles() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Icon(
        Icons.replay_10,
        color: texto,
        size: 30,
      ),
      Icon(
        Icons.play_circle_fill,
        color: acento,
        size: 55,
      ),
      Icon(
        Icons.forward_10,
        color: texto,
        size: 30,
      ),
      Icon(
        Icons.fullscreen,
        color: texto,
        size: 30,
      ),
    ],
  );
}


// INFORMACIÓN DE LA PELÍCULA
Widget informacion() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Hambre de poder",
        style: TextStyle(
          color: texto,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 12),

      Text(
        "2016  •  Motivacional  •  169 min",
        style: TextStyle(
          color: textoSecundario,
          fontSize: 14,
        ),
      ),
      SizedBox(height: 12),

      Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: fondoSecundario,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: acento),
        ),
        child: Text(
          "13+",
          style: TextStyle(
            color: acento,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      SizedBox(height: 24),

      Text(
        "Sinopsis",
        style: TextStyle(
          color: texto,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 12),

      Text(
        "Tras un fatídico encuentro con los hermanos McDonald, Ray Kroc, un vendedor en problemas, quiere cambiar la manera en que se hacen y se venden las hamburguesas.",
        style: TextStyle(
          color: textoSecundario,
          fontSize: 14,
          height: 1.5,
        ),
      ),
    ],
  );
}

// DISEÑO DE BOTONES
Widget botones(IconData icono, String titulo) {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: fondoSecundario,
      borderRadius: BorderRadius.circular(25),
      border: Border.all(color: borde),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icono,
          color: acento,
          size: 22,
        ),
        SizedBox(width: 8),
        Flexible(
          child: Text(
            titulo,
            style: TextStyle(
              color: texto,
              fontSize: 14,
            ),
          ),
        ),
      ],
    ),
  );
}

// ACCIONES DE LA PELÍCULA
Widget acciones() {
  return Row(
    children: [
      Expanded(
        child: botones(
          Icons.favorite_border,
          "Mi lista",
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: botones(
          Icons.share_outlined,
          "Compartir",
        ),
      ),
    ],
  );
}