
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  static const Color azul = Color(0xFF123B66);
  static const Color fondo = Color(0xFFF3F6FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: const Text('Contactarnos'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.support_agent,
                      size: 70,
                      color: azul,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Estamos aquí para ayudarte',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: azul,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Si necesitas asistencia técnica, '
                      'puedes consultar la información '
                      'de contacto de nuestro equipo.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    ListTile(
                      leading: const Icon(
                        Icons.phone_outlined,
                        color: azul,
                      ),
                      title: const Text('Teléfono'),
                      subtitle: const Text(
                        'Pendiente de configurar',
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(
                        Icons.email_outlined,
                        color: azul,
                      ),
                      title: const Text('Correo electrónico'),
                      subtitle: const Text(
                        'Pendiente de configurar',
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(
                        Icons.access_time,
                        color: azul,
                      ),
                      title: const Text('Horario de atención'),
                      subtitle: const Text(
                        'Por definir',
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Volver al inicio'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: azul,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
