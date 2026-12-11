
import 'package:material_ui/material_ui.dart';
import 'request_storage.dart';

class ConsultRequestScreen extends StatefulWidget {
  const ConsultRequestScreen({super.key});

  @override
  State<ConsultRequestScreen> createState() =>
      _ConsultRequestScreenState();
}

class _ConsultRequestScreenState
    extends State<ConsultRequestScreen> {
  final TextEditingController numeroController =
      TextEditingController();

  static const Color azul = Color(0xFF123B66);

  bool consultando = false;
  Map<String, dynamic>? solicitud;
  String? mensajeError;

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  Future<void> consultarSolicitud() async {
    final numero = numeroController.text.trim();

    if (numero.isEmpty) {
      setState(() {
        solicitud = null;
        mensajeError = 'Ingresa el número de tu solicitud.';
      });
      return;
    }

    setState(() {
      consultando = true;
      solicitud = null;
      mensajeError = null;
    });

    try {
      final solicitudes =
          await RequestStorage.obtenerSolicitudes();

      Map<String, dynamic>? resultado;

      for (final item in solicitudes) {
        final numeroGuardado =
            (item['numero'] ?? '').toString().trim();

        if (numeroGuardado.toUpperCase() ==
            numero.toUpperCase()) {
          resultado = item;
          break;
        }
      }

      if (!mounted) return;

      setState(() {
        solicitud = resultado;

        if (resultado == null) {
          mensajeError =
              'No encontramos esa solicitud. '
              'Comprueba el número e inténtalo de nuevo.';
        }
      });
    } catch (error) {
      debugPrint('Error al consultar solicitud: $error');

      if (!mounted) return;

      setState(() {
        mensajeError =
            'No se pudo consultar la solicitud. '
            'Revisa el almacenamiento de la aplicación.';
      });
    } finally {
      if (mounted) {
        setState(() {
          consultando = false;
        });
      }
    }
  }

  Widget mostrarDato(String titulo, dynamic valor) {
    final texto = valor?.toString() ?? '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            texto.isEmpty ? 'No disponible' : texto,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      appBar: AppBar(
        backgroundColor: azul,
        foregroundColor: Colors.white,
        title: const Text('Consultar mi solicitud'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.assignment_outlined,
                      size: 65,
                      color: azul,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Consulta tu solicitud',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: azul,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Introduce el número de tu solicitud '
                      'para consultar su información.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: numeroController,
                      textCapitalization:
                          TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Número de solicitud',
                        hintText: 'Ej. SOL-001',
                        prefixIcon: Icon(
                          Icons.confirmation_number_outlined,
                        ),
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => consultarSolicitud(),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed:
                            consultando ? null : consultarSolicitud,
                        icon: consultando
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.search),
                        label: Text(
                          consultando
                              ? 'Consultando...'
                              : 'Consultar solicitud',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: azul,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),
                    if (mensajeError != null) ...[
                      const SizedBox(height: 18),
                      Text(
                        mensajeError!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                    if (solicitud != null) ...[
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),
                      const Text(
                        'Solicitud encontrada',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: azul,
                        ),
                      ),
                      const SizedBox(height: 20),
                      mostrarDato(
                        'Número de referencia',
                        solicitud!['numero'],
                      ),
                      mostrarDato(
                        'Cliente',
                        solicitud!['nombre'],
                      ),
                      mostrarDato(
                        'Servicio',
                        solicitud!['servicio'],
                      ),
                      mostrarDato(
                        'Tipo de problema',
                        solicitud!['problema'],
                      ),
                      mostrarDato(
                        'Descripción',
                        solicitud!['descripcion'],
                      ),
                      mostrarDato(
                        'Estado',
                        solicitud!['estado'],
                      ),
                      mostrarDato(
                        'Fecha de registro',
                        solicitud!['fecha'],
                      ),
                    ],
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
