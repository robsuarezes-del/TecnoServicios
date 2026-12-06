
import 'package:flutter/material.dart';
import 'support_form_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const Color azul = Color(0xFF123B66);
  static const Color fondo = Color(0xFFF3F6FA);

  final List<Map<String, dynamic>> servicios = const [
    {
      'nombre': 'Mantenimiento de ordenadores',
      'descripcion':
          'Diagnóstico, limpieza y reparación de ordenadores y portátiles.',
      'icono': Icons.laptop_outlined,
    },
    {
      'nombre': 'Redes e Internet',
      'descripcion':
          'Instalación, configuración y solución de problemas de red.',
      'icono': Icons.wifi,
    },
    {
      'nombre': 'Cámaras de seguridad',
      'descripcion':
          'Instalación y configuración de sistemas de videovigilancia.',
      'icono': Icons.videocam_outlined,
    },
    {
      'nombre': 'Impresoras',
      'descripcion':
          'Configuración, instalación y solución de problemas de impresión.',
      'icono': Icons.print_outlined,
    },
    {
      'nombre': 'Programas y sistemas',
      'descripcion':
          'Instalación y configuración de programas y sistemas operativos.',
      'icono': Icons.install_desktop_outlined,
    },
    {
      'nombre': 'Soporte técnico general',
      'descripcion':
          'Ayuda y asistencia para otros problemas tecnológicos.',
      'icono': Icons.support_agent,
    },
  ];

  void _abrirFormulario(
    BuildContext context,
    String nombreServicio,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SupportFormScreen(
          servicioInicial: nombreServicio,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: const Text(
          'Nuestros servicios',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: azul,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 4),

          const Text(
            'SUÁREZ NECK',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: azul,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Soluciones tecnológicas para ti y tu negocio.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Selecciona el servicio que necesitas:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: azul,
            ),
          ),

          const SizedBox(height: 12),

          ...servicios.map((servicio) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 2,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  _abrirFormulario(
                    context,
                    servicio['nombre'] as String,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8EFF7),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          servicio['icono'] as IconData,
                          color: azul,
                          size: 28,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              servicio['nombre'] as String,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: azul,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              servicio['descripcion'] as String,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Solicitar este servicio →',
                              style: TextStyle(
                                color: azul,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 12),

          const Text(
            'Suárez Neck · Tu solución tecnológica comienza aquí.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: azul,
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
