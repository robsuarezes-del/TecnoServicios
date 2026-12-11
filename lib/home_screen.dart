
import 'package:material_ui/material_ui.dart';
import 'support_form_screen.dart';
import 'consult_request_screen.dart';
import 'contact_screen.dart';
import 'services_screen.dart';
import 'admin_dashboard_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color azul = Color(0xFF123B66);
  static const Color fondo = Color(0xFFF3F6FA);

  Widget crearBoton({
    required BuildContext context,
    required IconData icono,
    required String titulo,
    required String descripcion,
    required VoidCallback accion,
    bool principal = false,
  }) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: accion,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: principal
                      ? azul
                      : const Color(0xFFE8EFF7),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icono,
                  color: principal ? Colors.white : azul,
                  size: 27,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: azul,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      descripcion,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: azul,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'SuarezNet',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 520,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  'assets/suareznet.png',
                  height: 150,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported_outlined,
                      size: 72,
                      color: azul,
                    );
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  '¡Bienvenido!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: azul,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Estamos aquí para ayudarte con '
                  'tus necesidades tecnológicas.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 26),

                // BOTÓN 1: SOLICITAR SOPORTE
                crearBoton(
                  context: context,
                  icono: Icons.build_outlined,
                  titulo: 'Solicitar soporte técnico',
                  descripcion: 'Cuéntanos qué problema tienes.',
                  principal: true,
                  accion: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const SupportFormScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // BOTÓN 2: CONSULTAR SOLICITUD
                crearBoton(
                  context: context,
                  icono: Icons.assignment_outlined,
                  titulo: 'Consultar mi solicitud',
                  descripcion: 'Revisa el estado de tu solicitud.',
                  accion: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ConsultRequestScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // BOTÓN 3: CONTACTARNOS
                crearBoton(
                  context: context,
                  icono: Icons.phone_outlined,
                  titulo: 'Contactarnos',
                  descripcion: 'Encuentra información de contacto.',
                  accion: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ContactScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // BOTÓN 4: NUESTROS SERVICIOS
                crearBoton(
                  context: context,
                  icono: Icons.computer_outlined,
                  titulo: 'Nuestros servicios',
                  descripcion:
                      'Conoce nuestros servicios tecnológicos.',
                  accion: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ServicesScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // BOTÓN 5: DASHBOARD DE ADMINISTRACIÓN
                crearBoton(
                  context: context,
                  icono: Icons.dashboard_outlined,
                  titulo: 'Dashboard de administración',
                  descripcion:
                      'Administra las solicitudes y sus estados.',
                  accion: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const AdminDashboardScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'Tu solución tecnológica comienza aquí.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: azul,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
