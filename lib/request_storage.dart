
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class RequestStorage {
  static const String _claveSolicitudes =
      'solicitudes_suarez_neck';

  // Obtener todas las solicitudes guardadas.
  static Future<List<Map<String, dynamic>>>
      obtenerSolicitudes() async {
    final preferencias =
        await SharedPreferences.getInstance();

    final contenido =
        preferencias.getString(_claveSolicitudes);

    if (contenido == null || contenido.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> datos = jsonDecode(contenido);

      return datos
          .map((dato) =>
              Map<String, dynamic>.from(dato as Map))
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Guardar una solicitud nueva.
  static Future<bool> guardarSolicitud(
    Map<String, dynamic> solicitud,
  ) async {
    final preferencias =
        await SharedPreferences.getInstance();

    final solicitudes = await obtenerSolicitudes();
    solicitudes.add(solicitud);

    return preferencias.setString(
      _claveSolicitudes,
      jsonEncode(solicitudes),
    );
  }

  // Buscar una solicitud por su número de referencia.
  static Future<Map<String, dynamic>?> buscarSolicitud(
    String numero,
  ) async {
    final solicitudes = await obtenerSolicitudes();

    for (final solicitud in solicitudes) {
      if ((solicitud['numero'] ?? '')
              .toString()
              .trim()
              .toLowerCase() ==
          numero.trim().toLowerCase()) {
        return solicitud;
      }
    }

    return null;
  }

  // Actualizar el estado de una solicitud existente.
  static Future<bool> actualizarEstado(
    String numero,
    String nuevoEstado,
  ) async {
    const estadosPermitidos = [
      'Pendiente',
      'En proceso',
      'Resuelta',
    ];

    if (!estadosPermitidos.contains(nuevoEstado)) {
      return false;
    }

    final preferencias =
        await SharedPreferences.getInstance();

    final solicitudes = await obtenerSolicitudes();
    bool encontrada = false;

    for (final solicitud in solicitudes) {
      final numeroGuardado =
          (solicitud['numero'] ?? '')
              .toString()
              .trim();

      if (numeroGuardado.toLowerCase() ==
          numero.trim().toLowerCase()) {
        solicitud['estado'] = nuevoEstado;
        encontrada = true;
        break;
      }
    }

    if (!encontrada) {
      return false;
    }

    return preferencias.setString(
      _claveSolicitudes,
      jsonEncode(solicitudes),
    );
  }
}

