import 'package:material_ui/material_ui.dart';
import 'request_storage.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState
    extends State<AdminDashboardScreen> {
  static const Color azul = Color(0xFF123B66);

  List<Map<String, dynamic>> solicitudes = [];
  bool cargando = true;

  final List<String> estados = [
    'Pendiente',
    'En proceso',
    'Resuelta',
  ];

  @override
  void initState() {
    super.initState();
    cargarSolicitudes();
  }

  Future<void> cargarSolicitudes() async {
    setState(() {
      cargando = true;
    });

    try {
      final datos =
          await RequestStorage.obtenerSolicitudes();

      if (!mounted) return;

      setState(() {
        solicitudes = datos;
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudieron cargar las solicitudes.',
          ),
        ),
      );
    }
  }

  Future<void> cambiarEstado(
    String numero,
    String nuevoEstado,
  ) async {
    final guardado =
        await RequestStorage.actualizarEstado(
      numero,
      nuevoEstado,
    );

    if (!mounted) return;

    if (guardado) {
      await cargarSolicitudes();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Estado actualizado a: $nuevoEstado',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo actualizar el estado.',
          ),
        ),
      );
    }
  }

  Widget mostrarDato(String titulo, dynamic valor) {
    final texto = valor?.toString() ?? '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        '$titulo: ${texto.isEmpty ? 'No disponible' : texto}',
        style: const TextStyle(fontSize: 14),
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
        title: const Text(
          'Dashboard de administración',
        ),
        actions: [
          IconButton(
            onPressed: cargarSolicitudes,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar lista',
          ),
        ],
      ),
      body: cargando
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : solicitudes.isEmpty
              ? const Center(
                  child: Text(
                    'No hay solicitudes registradas.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh: cargarSolicitudes,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: solicitudes.length,
                    itemBuilder: (context, index) {
                      final solicitud =
                          solicitudes[index];

                      final numero =
                          (solicitud['numero'] ?? '')
                              .toString();

                      final estadoActual =
                          (solicitud['estado'] ??
                                  'Pendiente')
                              .toString();

                      final estadoValido =
                          estados.contains(estadoActual)
                              ? estadoActual
                              : 'Pendiente';

                      return Card(
                        color: Colors.white,
                        elevation: 2,
                        margin: const EdgeInsets.only(
                          bottom: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding:
                              const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.assignment_outlined,
                                    color: azul,
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Solicitud de soporte',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight:
                                            FontWeight.bold,
                                        color: azul,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              mostrarDato(
                                'Número',
                                numero,
                              ),
                              mostrarDato(
                                'Cliente',
                                solicitud['nombre'],
                              ),
                              mostrarDato(
                                'Servicio',
                                solicitud['servicio'],
                              ),
                              mostrarDato(
                                'Problema',
                                solicitud['problema'],
                              ),
                              mostrarDato(
                                'Descripción',
                                solicitud['descripcion'],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Estado de la solicitud',
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  color: azul,
                                ),
                              ),
                              const SizedBox(height: 8),
                              DropdownButtonFormField<String>(
                                initialValue: estadoValido,
                                decoration:
                                    const InputDecoration(
                                  border:
                                      OutlineInputBorder(),
                                  contentPadding:
                                      EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                ),
                                items: estados.map((estado) {
                                  return DropdownMenuItem<
                                      String>(
                                    value: estado,
                                    child: Text(estado),
                                  );
                                }).toList(),
                                onChanged: (nuevoEstado) {
                                  if (nuevoEstado != null &&
                                      nuevoEstado !=
                                          estadoValido &&
                                      numero.isNotEmpty) {
                                    cambiarEstado(
                                      numero,
                                      nuevoEstado,
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}