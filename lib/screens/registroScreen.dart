import 'package:material_ui/material_ui.dart';

//STATELESS WIDGET - stless
class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return cuerpoRegistro(context);
  }
}

//FUNCIÓN PARA EL CUERPO
Widget cuerpoRegistro(BuildContext context) {
  return SingleChildScrollView(
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: 24, //espacio a los lados
        vertical: 32, //espacio arriba y abajo
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.person, color: Color(0xFFA855F7), size: 64),
          SizedBox(height: 12),
          Text(
            "Crea tu cuenta",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFA1A1B5),
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),
          Text(
            "Regístrate y vive una nueva experiencia con nuestras películas",
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFA1A1B5), fontSize: 14),
          ),

          //CAMPO NOMBRES ====
          SizedBox(height: 24),
          TextField(
            style: TextStyle(color: Color(0xFFF8FAFC)),
            decoration: campo("Nombres completos", Icons.person_outline),
          ),

          //ESPACIO =============
          SizedBox(height: 12),

          //CORREO ELECTRÓNICO
          TextField(
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(color: Color(0xFFF8FAFC)),
            decoration: campo("Correo electrónico", Icons.email_outlined),
          ),

          //ESPACIO
          SizedBox(height: 12),

          //CONTRASEÑA
          TextField(
            obscureText: true, //oculta la contraseña
            style: TextStyle(color: Color(0xFFF8FAFC)),
            decoration: campo("Contraseña", Icons.lock_outline_rounded),
          ),

          //ESPACIO
          SizedBox(height: 12),

          //CONFIRMACIÓN DE CONTRASEÑA
          TextField(
            obscureText: true,
            style: TextStyle(color: Color(0xFFF8FAFC)),
            decoration: campo("Confirmar contraseña", Icons.lock_outlined),
          ),

          //ESPACIO
          SizedBox(height: 24),

          //BOTÓN 'CREAR CUENTA'
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF7C3AED),
              foregroundColor: Color(0xFFF8FAFC),
              padding: EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text("Crear cuenta"),
          ),

          //ESPACIO
          SizedBox(height: 12),

          //Ya tengo cuenta
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              "Ya tengo cuenta",
              style: TextStyle(color: Color(0xFFA855F7), fontSize: 14),
            ),
          ),

           //ESPACIO
          SizedBox(height: 28),

          Text("FINEX",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFFA855F7),
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 4
          ),
          ),
        ], //Children
      ),
    ),
  );
}

//ESTILOS DE LOS CAMPOS - plantilla reutilizable
InputDecoration campo(String nombre, IconData icono) {
  return InputDecoration(
    labelText: nombre,
    labelStyle: TextStyle(color: Color(0xFFA1A1B5)),
    prefixIcon: Icon(icono, color: Color(0xFFA855F7)),
    filled: true,
    fillColor: Color(0xFF141725),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(25),
      borderSide: BorderSide(color: Color(0xFF303348)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(25),
      borderSide: BorderSide(color: Color(0xFFA855F7)),
    ),
  );
}
