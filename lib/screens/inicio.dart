import 'package:material_ui/material_ui.dart';

import 'registro.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    const texto = Color(0xFFF8FAFC);
    const acento = Color(0xFFA855F7);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              const Icon(Icons.play_arrow_outlined, color: acento, size: 64),
              const Text.rich(
                TextSpan(
                  text: '¡Bienvenido a ',
                  children: [
                    TextSpan(text: 'Cine'),
                    TextSpan(
                      text: 'App',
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
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  foregroundColor: texto,
                  padding: const EdgeInsets.all(16),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: acento),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Scaffold(
                        appBar: AppBar(
                          title: const Text('Registro'),
                          backgroundColor: const Color(0xFF090B14),
                          foregroundColor: texto,
                        ),
                        backgroundColor: const Color(0xFF090B14),
                        body: const Registro(),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.person_add_outlined),
                label: const Text('Registrarse'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFF141725),
                  foregroundColor: texto,
                  padding: const EdgeInsets.all(16),
                  side: const BorderSide(color: acento),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: const Color(0xFF141725),
                      title: const Text(
                        'Iniciar sesión',
                        style: TextStyle(color: texto),
                      ),
                      content: const Text(
                        'El acceso a cuentas aún no está disponible.',
                        style: TextStyle(color: Color(0xFFA1A1B5)),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Cerrar',
                            style: TextStyle(color: texto),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.login_outlined, color: acento),
                label: const Text('Iniciar sesión'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
