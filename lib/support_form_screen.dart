
import 'package:material_ui/material_ui.dart';
import 'request_storage.dart';

class SupportFormScreen extends StatefulWidget {
  final String? servicioInicial;

  const SupportFormScreen({
    super.key,
    this.servicioInicial,
  });

  @override
  State<SupportFormScreen> createState() =>
      _SupportFormScreenState();
}

class _SupportFormScreenState extends State<SupportFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();

  String? _servicioSeleccionado;
  String? _tipoProblema;
  bool _guardando = false;

  static const Color azul = Color(0xFF123B66);
  static const Color fondo = Color(0xFFF3F6FA);

  final List<String> _servicios = [
    'Mantenimiento de ordenadores',
    'Redes e Internet',
    'Cámaras de seguridad',
    'Impresoras',
    'Programas y sistemas',
    'Soporte técnico general',
  ];

  final List<String> _tiposProblema = [
    'Internet lento',
    'Sin conexión a Internet',
    'Problema con el Wi-Fi',
    'Problema con un equipo',
    'Problema de instalación',
    'Otro problema',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.servicioInicial != null &&
        _servicios.contains(widget.servicioInicial)) {
      _servicioSeleccionado = widget.servicioInicial;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  String _generarNumeroSolicitud() {
    final ahora = DateTime.now();

    final fecha =
        '${ahora.year}'
        '${ahora.month.toString().padLeft(2, '0')}'
        '${ahora.day.toString().padLeft(2, '0')}';

    final hora =
        '${ahora.hour.toString().padLeft(2, '0')}'
        '${ahora.minute.toString().padLeft(2, '0')}'
        '${ahora.second.toString().padLeft(2, '0')}';

    return 'SOL-$fecha-$hora-'
        '${ahora.microsecond.toString().padLeft(6, '0')}';
  }

  Future<void> _enviarSolicitud() async {
    if (_guardando) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _guardando = true;
    });

    final numero = _generarNumeroSolicitud();
    final nombre = _nombreController.text.trim();
    final servicio = _servicioSeleccionado!;
    final problema = _tipoProblema!;
    final descripcion = _descripcionController.text.trim();

    try {
      final guardada = await RequestStorage.guardarSolicitud({
        'numero': numero,
        'nombre': nombre,
        'servicio': servicio,
        'problema': problema,
        'descripcion': descripcion,
        'estado': 'Pendiente',
        'fecha': DateTime.now().toIso8601String(),
      });

      if (!mounted) return;

      if (!guardada) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se pudo guardar la solicitud. Inténtalo de nuevo.',
            ),
          ),
        );
        return;
      }

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            icon: const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 55,
            ),
            title: const Text(
              '¡Solicitud registrada!',
              textAlign: TextAlign.center,
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tu solicitud se ha guardado correctamente.',
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Número de referencia:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SelectableText(
                    numero,
                    style: const TextStyle(
                      color: azul,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text('Cliente: $nombre'),
                  const SizedBox(height: 6),
                  Text('Servicio: $servicio'),
                  const SizedBox(height: 6),
                  Text('Problema: $problema'),
                  const SizedBox(height: 6),
                  Text('Descripción: $descripcion'),
                  const SizedBox(height: 10),
                  const Text(
                    'Estado inicial: Pendiente',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: azul,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Guarda tu número de referencia para consultar '
                    'la solicitud más adelante.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              FilledButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                },
                child: const Text('Entendido'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      _formKey.currentState!.reset();
      _nombreController.clear();
      _descripcionController.clear();

      setState(() {
        _servicioSeleccionado = null;
        _tipoProblema = null;
      });
    } catch (error, stackTrace) {
      debugPrint('ERROR AL GUARDAR SOLICITUD: $error');
      debugPrint('DETALLES DEL ERROR: $stackTrace');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar: $error'),
          duration: const Duration(seconds: 12),
          action: SnackBarAction(
            label: 'Cerrar',
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: const Text(
          'Solicitar soporte',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: azul,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              elevation: 3,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.support_agent,
                        size: 65,
                        color: azul,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Formulario de soporte técnico',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: azul,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Cuéntanos qué servicio necesitas y te ayudaremos.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 25),

                      TextFormField(
                        controller: _nombreController,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: 'Nombre del cliente',
                          prefixIcon: const Icon(
                            Icons.person_outline,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Ingresa tu nombre';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      DropdownButtonFormField<String>(
                        initialValue: _servicioSeleccionado,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: 'Servicio solicitado',
                          prefixIcon: const Icon(
                            Icons.computer_outlined,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: _servicios.map((servicio) {
                          return DropdownMenuItem<String>(
                            value: servicio,
                            child: Text(
                              servicio,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _servicioSeleccionado = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Selecciona un servicio';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      DropdownButtonFormField<String>(
                        initialValue: _tipoProblema,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: 'Tipo de problema',
                          prefixIcon: const Icon(
                            Icons.build_outlined,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: _tiposProblema.map((tipo) {
                          return DropdownMenuItem<String>(
                            value: tipo,
                            child: Text(tipo),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _tipoProblema = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Selecciona un problema';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      TextFormField(
                        controller: _descripcionController,
                        maxLines: 4,
                        maxLength: 500,
                        decoration: InputDecoration(
                          labelText: 'Descripción del problema',
                          hintText: 'Describe qué está sucediendo...',
                          alignLabelWithHint: true,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(bottom: 65),
                            child: Icon(
                              Icons.description_outlined,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Describe el problema';
                          }
                          if (value.trim().length < 5) {
                            return 'Escribe al menos 5 caracteres';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: _guardando
                            ? null
                            : _enviarSolicitud,
                        icon: _guardando
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send),
                        label: Text(
                          _guardando
                              ? 'Guardando solicitud...'
                              : 'Enviar solicitud',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: azul,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(
                            double.infinity,
                            52,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Recuerda guardar tu número de referencia.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


