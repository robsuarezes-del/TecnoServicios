import 'package:app_ecotec/request_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const solicitud = <String, dynamic>{
    'numero': 'SOL-001',
    'nombre': 'Cliente de prueba',
    'servicio': 'Redes e Internet',
    'problema': 'Internet lento',
    'descripcion': 'La conexion se interrumpe.',
    'estado': 'Pendiente',
    'fecha': '2026-12-11T08:00:00',
  };

  setUp(() {
    // Cada prueba trabaja con preferencias simuladas y vacias.
    SharedPreferences.setMockInitialValues({});
  });

  test('El almacenamiento nuevo no contiene solicitudes', () async {
    expect(await RequestStorage.obtenerSolicitudes(), isEmpty);
  });

  test('Guarda y recupera solicitudes sin perder los datos anteriores', () async {
    expect(await RequestStorage.guardarSolicitud(solicitud), isTrue);
    final segunda = {...solicitud, 'numero': 'SOL-002'};
    expect(await RequestStorage.guardarSolicitud(segunda), isTrue);

    final guardadas = await RequestStorage.obtenerSolicitudes();
    expect(guardadas, equals([solicitud, segunda]));
  });

  test('Busca la referencia sin distinguir mayusculas ni espacios', () async {
    await RequestStorage.guardarSolicitud(solicitud);

    final resultado = await RequestStorage.buscarSolicitud('  sol-001  ');
    expect(resultado, equals(solicitud));
  });

  test('Una referencia inexistente devuelve null', () async {
    await RequestStorage.guardarSolicitud(solicitud);

    expect(await RequestStorage.buscarSolicitud('SOL-999'), isNull);
  });
}
