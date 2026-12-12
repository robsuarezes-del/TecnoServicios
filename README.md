# SuarezNet — Aplicación móvil de soporte técnico
![Logotipo de SuarezNet](assets/c8e21b30-293a-4e81-9909-831a4211524b.png)
Soluciones tecnológicas para ti y tu negocio.
SuarezNet es una aplicación desarrollada con Flutter y Dart para registrar solicitudes de soporte técnico, consultar su referencia y dar seguimiento al estado de atención.
Datos académicos
Autor: Robinson Eduardo Suárez Luna
Asignatura: Programación para Dispositivos Móviles (Programación IV)
Institución: Universidad ECOTEC
Docente: Gregorio Cruz
Repositorio: TecnoServicios en GitHub
Versión indicada en la documentación: `v1.0.0`
1. Descripción del proyecto
La aplicación organiza el registro y seguimiento de solicitudes de soporte técnico. Permite registrar una incidencia, consultar su referencia y revisar el estado de atención. También incluye una pantalla de servicios, información de contacto, un panel administrativo y una vista de datos de ejemplo obtenidos desde una API REST pública.
El propósito del proyecto es aplicar conceptos de desarrollo móvil: navegación entre pantallas, formularios, modelos de datos, llamadas HTTP asíncronas, listas dinámicas y almacenamiento local.
2. Problema y objetivos
En un servicio técnico, la falta de un identificador de caso puede dificultar el seguimiento de las incidencias. SuarezNet propone un flujo sencillo para registrar los datos básicos, generar una referencia y consultar el estado.
Objetivo general
Desarrollar una aplicación móvil que permita registrar y dar seguimiento a solicitudes de soporte, integrando navegación, validación de formularios, consumo de API REST y persistencia local.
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
La compilación de un APK y su publicación en GitHub Releases deben considerarse completadas únicamente cuando el archivo se haya generado y esté disponible en la publicación correspondiente.
4. Tecnologías utilizadas
Tecnología	Uso
Flutter	Framework para desarrollar la interfaz multiplataforma.
Dart	Lenguaje de programación de la aplicación.
`http`	Realización de solicitudes HTTP al servicio REST.
`Future`, `async` y `await`	Gestión de operaciones asíncronas.
JSON	Formato de los datos recibidos y serializados.
`SharedPreferences`	Persistencia local de información sencilla.
Git y GitHub	Control de versiones, documentación y colaboración.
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
└── c8e21b30-293a-4e81-9909-831a4211524b.png
```
`main.dart`: inicializa la aplicación y su navegación.
`models/support_request.dart`: representa una solicitud y contiene la conversión entre objetos y datos JSON cuando corresponde.
`services/api_service.dart`: concentra la comunicación con el servicio REST.
`screens/`: contiene las pantallas de la aplicación.
`widgets/support_form_fields.dart`: reúne componentes reutilizables del formulario.
`request_storage.dart`: gestiona el guardado y la recuperación local de solicitudes.
`assets/`: contiene la imagen utilizada en el README. El nombre del recurso debe coincidir exactamente con el archivo guardado en el repositorio.
6. Consumo de API REST
La pantalla de datos externos consume el siguiente endpoint público:
`https://jsonplaceholder.typicode.com/posts?_limit=10`
Este servicio devuelve publicaciones ficticias de prueba. No son solicitudes reales de clientes y se utilizan para demostrar el consumo de una API REST.
La llamada HTTP se procesa de forma asíncrona. La respuesta se interpreta como JSON y los elementos se presentan en una lista dinámica. El uso de operaciones asíncronas permite esperar la respuesta de la red sin bloquear la interfaz durante la solicitud.
Ejemplo ilustrativo del patrón en Dart:
```dart
final response = await http.get(uri);

if (response.statusCode == 200) {
  final data = jsonDecode(response.body);
  // Transformar los datos y mostrarlos en la interfaz.
} else {
  throw Exception('No fue posible cargar los datos');
}
```
Este fragmento es un ejemplo conceptual; para verificar los nombres de métodos, las validaciones y el tratamiento de errores exactos, se debe consultar `lib/services/api_service.dart` y la pantalla que consume el servicio.
7. Modelo de datos y persistencia
El modelo `SupportRequest` representa los datos de una solicitud, por ejemplo, la información del cliente, el servicio, el problema, la descripción, la referencia y el estado. La conversión JSON permite transformar datos entre representaciones cuando corresponde.
`SharedPreferences` permite almacenar datos sencillos de forma local en el dispositivo. En este proyecto se utiliza para conservar solicitudes entre usos de la aplicación.
Para demostrar la persistencia, se recomienda registrar una solicitud, cerrar completamente la aplicación, abrirla de nuevo y comprobar que la información sigue disponible.
8. Instalación y ejecución
Requisitos
Flutter SDK instalado y configurado.
Android SDK para compilar la versión Android.
Git.
Un editor compatible, por ejemplo, Visual Studio Code.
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
Para generar un APK de lanzamiento:
```bash
flutter build apk --release
```
El archivo generado normalmente se encuentra en:
```text
build/app/outputs/flutter-apk/app-release.apk
```
La ruta y la existencia del APK deben verificarse después de una compilación exitosa.
9. Pruebas y evidencias
Las evidencias del informe deben mostrar, mediante capturas reales, las pantallas y los comportamientos que se hayan probado: pantalla principal, formulario, registro de una solicitud, consulta por referencia, panel administrativo, cambios de estado y listado de resultados de la API.
Durante una prueba sin conexión se observó que la vista de datos externos no terminó de cargar. Esto documenta una incidencia de conectividad, pero no demuestra por sí solo que la aplicación muestre un mensaje de error propio ni que el botón de reintento funcione. Esas condiciones solo deben declararse como verificadas si se probaron por separado.
Para documentar la persistencia, se debe registrar una solicitud, cerrar y volver a abrir la aplicación y comprobar que la información continúa disponible. Las pruebas de validación deben mostrar qué ocurre al dejar campos obligatorios vacíos o introducir datos inválidos.
10. Investigación técnica adicional
Consumo asíncrono de servicios REST
Una aplicación móvil que consume servicios REST debe enviar una solicitud HTTP, comprobar el resultado y procesar el cuerpo de la respuesta. Cuando el servicio devuelve JSON, los datos pueden convertirse a estructuras de Dart y presentarse en los componentes de interfaz. El uso de `async` y `await` permite expresar de forma clara el flujo de operaciones asíncronas.
Es importante contemplar los distintos resultados de la comunicación: una respuesta satisfactoria, una respuesta HTTP no satisfactoria y errores de conectividad. La interfaz debe informar al usuario del estado de la operación y ofrecer un nuevo intento cuando corresponda. En este proyecto, el comportamiento exacto del mensaje de error y del reintento debe comprobarse en el código y mediante una prueba.
Persistencia local
`SharedPreferences` es apropiado para preferencias y datos sencillos. Para aplicaciones que requieran consultas complejas, relaciones entre entidades o grandes volúmenes de registros, conviene evaluar una base de datos local estructurada. Si las solicitudes debieran compartirse entre varios usuarios o dispositivos, también sería necesario diseñar un backend y definir medidas de autenticación, autorización y protección de datos.
Fuentes bibliográficas
Flutter. (s. f.). Fetch data from the internet. https://docs.flutter.dev/cookbook/networking/fetch-data
Dart. (s. f.). Asynchronous programming: futures, async, await. https://dart.dev/language/async
Flutter. (s. f.). JSON and serialization. https://docs.flutter.dev/data-and-backend/serialization/json
Flutter packages. (s. f.). shared_preferences. https://pub.dev/packages/shared_preferences
JSONPlaceholder. (s. f.). Guide. https://jsonplaceholder.typicode.com/guide/
11. Repositorio, versión y colaboración
Repositorio: https://github.com/robsuarezes-del/TecnoServicios
Pull Requests: consultar la pestaña correspondiente del repositorio.
La actividad académica exige colaboración con dos compañeros, incluyendo issues, mejoras en ramas, Pull Requests, revisiones y commits. Este README no sustituye esas acciones. Para completar esta sección deben añadirse los nombres y enlaces reales de los compañeros, los issues creados, los PR enviados y recibidos, las revisiones y las evidencias de commits. No se deben inventar nombres, enlaces ni contribuciones.
Si la versión `v1.0.0` y su APK ya están publicados, añade aquí el enlace directo a la release comprobada. No se debe indicar que existe un APK publicado si no está disponible en GitHub Releases.
12. Declaración de uso de inteligencia artificial
Se utilizaron herramientas de inteligencia artificial como apoyo para organizar ideas, mejorar la redacción técnica y preparar explicaciones de la documentación. El estudiante debe revisar el contenido, comprobar que corresponde al código real y declarar el uso de estas herramientas conforme a las indicaciones del docente. La responsabilidad sobre el código, las pruebas y la entrega final corresponde al estudiante.
La declaración debe revisarse, completarse y firmarse por el autor si así lo exige la consigna académica.
13. Licencia y alcance
Proyecto académico desarrollado con fines de aprendizaje. La API JSONPlaceholder proporciona datos de demostración; por tanto, esos datos no representan solicitudes reales de atención al cliente. La aplicación no debe presentarse como un sistema de producción conectado a una plataforma real sin implementar un backend, controles de seguridad, autenticación y almacenamiento apropiados.
