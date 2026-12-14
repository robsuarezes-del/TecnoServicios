import 'package:app_ecotec/request_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const primera = <String, dynamic>{
    'numero': 'SOL-001',
    'nombre': 'Cliente de prueba',
    'servicio': 'Impresoras',
    'problema': 'Problema con un equipo',
    'descripcion': 'La impresora no responde.',
    'estado': 'Pendiente',
    'fecha': '2026-12-11T08:00:00',
  };
  final segunda = Map<String, dynamic>.of(primera)
    ..['numero'] = 'SOL-002';

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await RequestStorage.guardarSolicitud(primera);
    await RequestStorage.guardarSolicitud(segunda);
  });

  test('Guarda el cambio de Pendiente a En proceso y Resuelta', () async {
    expect(await RequestStorage.actualizarEstado('SOL-001', 'En proceso'),
        isTrue);
    final enProceso = await RequestStorage.buscarSolicitud('SOL-001');
    expect(enProceso?['estado'], 'En proceso');

    expect(await RequestStorage.actualizarEstado('SOL-001', 'Resuelta'),
        isTrue);
    final resuelta = await RequestStorage.buscarSolicitud('SOL-001');
    expect(resuelta?['estado'], 'Resuelta');
  });

  test('Actualiza una solicitud sin alterar los otros registros', () async {
    expect(await RequestStorage.actualizarEstado(' sol-001 ', 'Resuelta'),
        isTrue);
    final solicitudes = await RequestStorage.obtenerSolicitudes();
    final primeraActualizada = Map<String, dynamic>.of(primera)
      ..['estado'] = 'Resuelta';
    expect(solicitudes, equals([primeraActualizada, segunda]));
  });

  test('Rechaza estados que no pertenecen al flujo de soporte', () async {
    expect(await RequestStorage.actualizarEstado('SOL-001', 'Invalido'),
        isFalse);
    expect(await RequestStorage.obtenerSolicitudes(), equals([primera, segunda]));
  });

  test('No modifica los datos si la referencia no existe', () async {
    expect(await RequestStorage.actualizarEstado('SOL-999', 'Resuelta'),
        isFalse);
    expect(await RequestStorage.obtenerSolicitudes(), equals([primera, segunda]));
  });
}
