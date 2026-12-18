import 'package:material_ui/material_ui.dart';

import 'registroScreen.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    const texto = Color(0xFFF8FAFC);
    const acento = Color(0xFFA855F7);

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Color(0xFF141725), Color(0xFF4C1D95)],
        ),
      ),
      child: SafeArea(
        minimum: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).top),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.play_arrow_outlined,
                    color: acento,
                    size: 64,
                  ),
                  const Text.rich(
                    TextSpan(
                      text: '¡Bienvenido a ',
                      children: [
                        TextSpan(text: 'Fine'),
                        TextSpan(
                          text: 'x',
                          style: TextStyle(color: acento),
                        ),
                        TextSpan(text: '!'),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: texto,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Explora el catálogo, descubre nuevas películas y elige qué ver hoy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFA1A1B5),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _FormularioAcceso(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FormularioAcceso extends StatefulWidget {
  const _FormularioAcceso();

  @override
  State<_FormularioAcceso> createState() => _FormularioAccesoState();
}

class _FormularioAccesoState extends State<_FormularioAcceso> {
  final correo = TextEditingController();
  final clave = TextEditingController();

  String mensaje = '';

  @override
  void dispose() {
    correo.dispose();
    clave.dispose();
    super.dispose();
  }

  void enviar() {
    final email = correo.text.trim().toLowerCase();
    final password = clave.text;
    setState(() {
      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
        mensaje = 'Ingresa un correo válido.';
      } else if (password.isEmpty) {
        mensaje = 'Ingresa tu contraseña.';
      } else {
        mensaje = 'El inicio de sesión aún no está conectado al servidor.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const texto = Color(0xFFF8FAFC);
    const acento = Color(0xFFA855F7);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: correo,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: texto),
          decoration: campo('Correo electrónico', Icons.email_outlined),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: clave,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          style: const TextStyle(color: texto),
          decoration: campo('Contraseña', Icons.lock_outline),
          onSubmitted: (_) => enviar(),
        ),
        if (mensaje.isNotEmpty)
          Text(mensaje, style: const TextStyle(color: texto, fontSize: 14)),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: enviar,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7C3AED),
            foregroundColor: texto,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
              side: const BorderSide(color: acento),
            ),
          ),
          icon: const Icon(Icons.login_outlined),
          label: const Text('Iniciar sesión'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: texto,
            side: const BorderSide(color: acento),
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Scaffold(
                  backgroundColor: const Color(0xFF090B14),
                  appBar: AppBar(
                    title: const Text('Registro'),
                    backgroundColor: const Color(0xFF090B14),
                    foregroundColor: texto,
                  ),
                  body: const RegistroScreen(),
                ),
              ),
            );
          },
          child: const Text('Registrarse'),
        ),
      ],
    );
  }

  InputDecoration campo(String nombre, IconData icono) {
    return InputDecoration(
      labelText: nombre,
      labelStyle: const TextStyle(color: Color(0xFFA1A1B5)),
      prefixIcon: Icon(icono, color: const Color(0xFFA855F7)),
      filled: true,
      fillColor: const Color(0xFF141725),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xFF303348)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xFFA855F7)),
      ),
    );
  }
}
