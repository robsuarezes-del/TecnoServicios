SuarezNet — Aplicación móvil de soporte técnico
![Logotipo de SuarezNet](assets/suareznet.png)
Soluciones tecnológicas para ti y tu negocio.
SuarezNet es una aplicación desarrollada con Flutter y Dart para registrar solicitudes de soporte técnico, consultar su referencia y dar seguimiento al estado de atención.

Autor: Robinson Eduardo Suárez Luna  
Asignatura: Programación para Dispositivos Móviles (Programación IV)  
Institución: Universidad ECOTEC  
Docente: Gregorio Cruz  
Repositorio: https://github.com/robsuarezes-del/TecnoServicios  
Versión publicada: `v1.0.0`
1. Descripción
La aplicación organiza el registro y seguimiento de solicitudes de soporte técnico. Permite registrar una incidencia, consultar su referencia y revisar el estado de atención. También incluye una pantalla de servicios, información de contacto, un panel administrativo y una vista de datos de ejemplo obtenidos desde una API REST pública.
El propósito del proyecto es aplicar conceptos de desarrollo móvil: navegación entre pantallas, formularios, modelos de datos, llamadas HTTP asíncronas, listas dinámicas y almacenamiento local.
2. Problema y objetivo
En un servicio técnico, la falta de un identificador de caso dificulta el seguimiento de las incidencias. SuarezNet propone un flujo sencillo para registrar los datos básicos, generar una referencia y consultar el estado.
Objetivo general: desarrollar una aplicación móvil que permita registrar y dar seguimiento a solicitudes de soporte, integrando navegación, validación de formularios, consumo de API REST y persistencia local.
Objetivos específicos
Organizar la interfaz en pantallas con responsabilidades diferenciadas.
Recoger los datos de una incidencia mediante un formulario.
Identificar la solicitud mediante una referencia.
Consultar y actualizar el estado de una solicitud en el panel administrativo.
Consumir una API REST con operaciones asíncronas.
Conservar solicitudes en almacenamiento local.
Documentar la estructura, las tecnologías y las pruebas del proyecto.
3. Funcionalidades
Pantalla principal con accesos a las funciones.
Formulario de solicitud de soporte técnico.
Generación de una referencia de solicitud.
Consulta de una solicitud por referencia.
Panel de administración con estados como Pendiente, En proceso y Resuelta.
Pantalla de servicios y pantalla de contacto.
Listado dinámico de resultados de una API REST.
Almacenamiento local de solicitudes con `SharedPreferences`.
Compilación para Android y publicación del APK en GitHub Releases.
4. Tecnologías
Tecnología	Uso
Flutter	Framework de interfaz multiplataforma.
Dart	Lenguaje de programación de la aplicación.
`http`	Solicitudes HTTP al servicio REST.
`Future`, `async` y `await`	Gestión de operaciones asíncronas.
JSON	Formato de los datos recibidos y serializados.
`SharedPreferences`	Persistencia local de información sencilla.
Git y GitHub	Control de versiones, documentación y publicación.
5. Estructura del código
```text
lib/
├── main.dart
├── models/
│   └── support_request.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── services_screen.dart
│   ├── support_form_screen.dart
│   ├── consult_request_screen.dart
│   ├── admin_dashboard_screen.dart
│   ├── contact_screen.dart
│   └── api_requests_screen.dart
├── widgets/
│   └── support_form_fields.dart
└── request_storage.dart
assets/
└── suareznet.png
```
`main.dart`: inicializa la aplicación y su navegación.
`models/support_request.dart`: representa una solicitud y contiene la conversión entre objetos y datos JSON.
`services/api_service.dart`: concentra la comunicación con el servicio REST.
`screens/`: contiene las pantallas de la aplicación.
`widgets/support_form_fields.dart`: reutiliza componentes del formulario.
`request_storage.dart`: gestiona el guardado y recuperación local de solicitudes.
`assets/suareznet.png`: recurso gráfico de la marca.
6. API REST
La pantalla de datos externos consume el endpoint público:
`https://jsonplaceholder.typicode.com/posts?_limit=10`
Este servicio devuelve publicaciones ficticias de prueba. No son solicitudes reales de clientes y se utilizan para demostrar el consumo de una API REST.
La llamada HTTP se procesa de forma asíncrona. La respuesta se interpreta como JSON y los elementos se presentan en una lista dinámica. El patrón asíncrono evita bloquear el hilo de interfaz mientras se espera la respuesta.
Ejemplo conceptual del patrón usado en Dart:
```dart
final response = await http.get(uri);

if (response.statusCode == 200) {
  final data = jsonDecode(response.body);
  // Transformar los datos y mostrarlos en la interfaz.
} else {
  throw Exception('No fue posible cargar los datos');
}
```
Este fragmento ilustra el patrón técnico; para verificar nombres, validaciones y tratamiento de errores exactos, se debe consultar el archivo `lib/services/api_service.dart` del repositorio.
7. Modelo de datos y persistencia
El modelo `SupportRequest` representa los datos de una solicitud, por ejemplo, la información del cliente, el servicio, el problema, la descripción, la referencia y el estado. La conversión JSON permite transformar datos entre representaciones cuando corresponda.
`SharedPreferences` permite almacenar datos sencillos de forma local en el dispositivo. En este proyecto se utiliza para conservar solicitudes entre usos de la aplicación. Para demostrar completamente la persistencia no basta con que exista el código: debe registrarse una solicitud, cerrar y volver a abrir la aplicación y comprobar que la información sigue disponible.
8. Instalación y ejecución
Requisitos
Flutter SDK instalado y configurado.
Android SDK para compilar la versión Android.
Git.
Editor compatible, por ejemplo Visual Studio Code.
Pasos
```bash
git clone https://github.com/robsuarezes-del/TecnoServicios.git
cd TecnoServicios
flutter pub get
flutter run
```
Para comprobar el estado del entorno:
```bash
flutter doctor
```
Para generar el APK de lanzamiento:
```bash
flutter build apk --release
```
El archivo generado se encuentra normalmente en:
```text
build/app/outputs/flutter-apk/app-release.apk
```
9. Pruebas y evidencias
Las evidencias incluidas en el informe muestran la pantalla principal, el formulario, el registro de una solicitud, la consulta por referencia, el panel administrativo y los cambios de estado, así como la pantalla que lista resultados de la API.
Durante una prueba sin conexión se observó que la vista no terminó de cargar. Esa observación documenta una incidencia de conectividad, pero no demuestra por sí sola que la aplicación presente un mensaje de error propio ni que el botón de reintento funcione. Esas dos condiciones deben comprobarse y documentarse por separado si forman parte de la evaluación.
La persistencia debe verificarse cerrando y reabriendo la aplicación. Las pruebas de validación deben mostrar qué ocurre al dejar campos obligatorios vacíos o introducir datos inválidos.
10. Investigación técnica adicional
El proyecto aplica el patrón de consumo asíncrono de servicios REST en Flutter. Una solicitud HTTP devuelve una respuesta que debe verificarse antes de interpretar el cuerpo. La respuesta JSON se transforma en estructuras Dart y se presenta mediante componentes de interfaz. El uso de `async` y `await` facilita expresar la secuencia sin bloquear la interfaz.
La persistencia local con `SharedPreferences` resulta adecuada para preferencias y datos sencillos. No sustituye a una base de datos relacional cuando se requieren consultas complejas, relaciones o grandes volúmenes de registros. Para una aplicación de producción que gestione solicitudes reales, se recomienda evaluar almacenamiento estructurado, sincronización con backend, autenticación y controles de acceso.
Fuentes bibliográficas
Flutter. (s. f.). Fetch data from the internet. https://docs.flutter.dev/cookbook/networking/fetch-data
Dart. (s. f.). Asynchronous programming: futures, async, await. https://dart.dev/language/async
Dart. (s. f.). JSON and serialization. https://docs.flutter.dev/data-and-backend/serialization/json
Flutter packages. (s. f.). shared_preferences. https://pub.dev/packages/shared_preferences
JSONPlaceholder. (s. f.). Guide. https://jsonplaceholder.typicode.com/guide/
11. Repositorio, versión y colaboración
Repositorio: https://github.com/robsuarezes-del/TecnoServicios
Release `v1.0.0`: https://github.com/robsuarezes-del/TecnoServicios/releases/tag/v1.0.0
Pull Request de documentación: consultar la pestaña Pull requests del repositorio.
La actividad académica exige colaboración con dos compañeros, incluyendo issues, mejoras en ramas, Pull Requests, revisiones y commits. Este README no reemplaza esas acciones. Antes de entregar, se deben añadir los nombres y enlaces reales de los compañeros, los issues creados, los PR enviados y recibidos, las revisiones y las evidencias de commits. No se incluyen nombres ni enlaces ficticios.
12. Declaración de uso de inteligencia artificial
Se utilizaron herramientas de inteligencia artificial como apoyo para organizar ideas, mejorar la redacción técnica y preparar explicaciones de documentación. El autor debe revisar el contenido, comprobar que corresponde al código real y declarar el uso de estas herramientas conforme a las indicaciones del docente. La responsabilidad sobre el código, las pruebas y la entrega final corresponde al estudiante.
13. Licencia y alcance
Proyecto académico desarrollado con fines de aprendizaje. La API JSONPlaceholder proporciona datos de demostración; la aplicación no debe presentarse como un sistema de producción conectado a una plataforma real de atención al cliente sin implementar un backend, seguridad, autenticación y almacenamiento apro
