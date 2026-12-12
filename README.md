SuarezNet --- Aplicación móvil de soporte técnico
![Logotipo de](assets/c8e21b30-293a-4e81-9909-831a4211524b.png)
Soluciones tecnológicas para ti y tu negocio.
SuarezNet es una aplicación desarrollada con Flutter y Dart para
registrar solicitudes de soporte técnico, consultar su referencia y dar
seguimiento al estado de atención.
Datos académicos
Autor: Robinson Eduardo Suárez Luna
Asignatura: Programación para Dispositivos Móviles (Programación
IV)

**Institución:** Universidad ECOTEC  

**Docente:** Gregorio Cruz  
**Repositorio:** [TecnoServicios en GitHub](https://github.com/robsuarezes-del/TecnoServicios)

Versión indicada en la documentación: `v1.0.0`

1. Descripción del proyecto
La aplicación organiza el registro y seguimiento de solicitudes de
soporte técnico. Permite registrar una incidencia, consultar su
referencia y revisar el estado de atención. También incluye una pantalla
de servicios, información de contacto, un panel administrativo y una
vista de datos de ejemplo obtenidos desde una API REST pública.
El propósito del proyecto es aplicar conceptos de desarrollo móvil, como
navegación entre pantallas, formularios, modelos de datos, llamadas HTTP
asíncronas, listas dinámicas y almacenamiento local.
2. Problema y objetivos
En un servicio técnico, la falta de un identificador de caso puede
dificultar el seguimiento de las incidencias. SuarezNet propone un flujo
sencillo para registrar los datos básicos, generar una referencia y
consultar el estado.
Objetivo general
Desarrollar una aplicación móvil que permita registrar y dar seguimiento
a solicitudes de soporte, integrando navegación, validación de
formularios, consumo de API REST y persistencia local.
Objetivos específicos
Organizar la interfaz en pantallas con responsabilidades
diferenciadas.
Recoger los datos de una incidencia mediante un formulario.
Identificar la solicitud mediante una referencia.
Consultar y actualizar el estado de una solicitud en el panel
administrativo.
Consumir una API REST mediante operaciones asíncronas.
Conservar solicitudes en almacenamiento local.
Documentar la estructura, las tecnologías y las pruebas del
proyecto.
3. Funcionalidades
La aplicación contempla las siguientes funcionalidades, que deben
contrastarse con la versión ejecutable del proyecto:
Pantalla principal con accesos a las funciones.
Formulario de solicitud de soporte técnico.
Generación de una referencia de solicitud.
Consulta de una solicitud por referencia.
Panel de administración con estados como Pendiente, En
proceso y Resuelta.
Pantalla de servicios y pantalla de contacto.
Listado dinámico de resultados de una API REST.
Almacenamiento local de solicitudes mediante `SharedPreferences`.
La compilación de un APK y su publicación en GitHub Releases solo deben
considerarse completadas cuando se haya generado el archivo y esté
disponible en la publicación correspondiente.
4. Tecnologías utilizadas
Tecnología                    Uso
---
Flutter                       Framework para desarrollar la interfaz multiplataforma.
Dart                          Lenguaje de programación de la aplicación.
`http`                        Realización de solicitudes HTTP al servicio REST.
`Future`, `async` y `await`   Gestión de operaciones asíncronas.
JSON                          Formato de los datos recibidos y serializados.
`SharedPreferences`           Persistencia local de información sencilla.
Git y GitHub                  Control de versiones, documentación y colaboración.
5. Estructura del código
La estructura documentada del proyecto es la siguiente. Comprueba que
los nombres coincidan con los archivos que realmente están en el
repositorio.
``` text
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
`models/support_request.dart`: representa una solicitud y contiene
la conversión entre objetos y datos JSON cuando corresponde.
`services/api_service.dart`: concentra la comunicación con el
servicio REST.
`screens/`: contiene las pantallas de la aplicación.
`widgets/support_form_fields.dart`: reúne componentes reutilizables
del formulario.
`request_storage.dart`: gestiona el guardado y la recuperación local
de solicitudes.
`assets/`: contiene la imagen utilizada en este README. La ruta debe
coincidir exactamente con el nombre del archivo guardado en GitHub.
6. Consumo de API REST
La pantalla de datos externos utiliza el siguiente endpoint público:
`https://jsonplaceholder.typicode.com/posts?_limit=10`
JSONPlaceholder devuelve publicaciones ficticias de prueba. No son
solicitudes reales de clientes; se utilizan para demostrar el consumo de
una API REST.
El flujo general consiste en realizar una solicitud HTTP, comprobar el
código de respuesta, interpretar el JSON y mostrar los resultados en una
lista. Las operaciones asíncronas permiten esperar la respuesta de la
red sin bloquear la interfaz durante la solicitud.
Ejemplo ilustrativo en Dart
``` dart
final response = await http.get(uri);

if (response.statusCode == 200) {
  final data = jsonDecode(response.body);
  // Transformar los datos y mostrarlos en la interfaz.
} else {
  throw Exception('No fue posible cargar los datos');
}
```
Este fragmento es un ejemplo conceptual. Para confirmar los nombres de
métodos, las validaciones y el tratamiento de errores exactos, se deben
revisar `lib/services/api_service.dart` y la pantalla que consume el
servicio.
7. Modelo de datos y persistencia
El modelo `SupportRequest` representa los datos de una solicitud, por
ejemplo, la información del cliente, el servicio, el problema, la
descripción, la referencia y el estado. La conversión JSON permite
transformar datos entre representaciones cuando corresponde.
`SharedPreferences` permite almacenar datos sencillos de forma local en
el dispositivo. En este proyecto se documenta su uso para conservar
solicitudes entre usos de la aplicación.
Prueba recomendada de persistencia
Registrar una solicitud de prueba.
Cerrar completamente la aplicación.
Abrirla nuevamente.
Comprobar si la solicitud continúa disponible.
Guardar una captura de pantalla como evidencia.
No se debe afirmar que la persistencia está comprobada hasta realizar
esta prueba.
8. Instalación y ejecución
Requisitos
Flutter SDK instalado y configurado.
Android SDK para compilar la versión Android.
Git.
Un editor compatible, por ejemplo, Visual Studio Code.
Pasos
Clonar el repositorio:
``` bash
git clone https://github.com/robsuarezes-del/TecnoServicios.git
cd TecnoServicios
```
Instalar las dependencias:
``` bash
flutter pub get
```
Comprobar el entorno:
``` bash
flutter doctor
```
Ejecutar la aplicación:
``` bash
flutter run
```
Generar un APK de lanzamiento
``` bash
flutter build apk --release
```
El archivo suele generarse en esta ruta:
``` text
build/app/outputs/flutter-apk/app-release.apk
```
La existencia del APK debe comprobarse después de una compilación
exitosa.
9. Pruebas y evidencias
El informe académico debe incluir capturas reales de las pantallas y los
comportamientos que se hayan probado. Entre las evidencias recomendadas
están:
Pantalla principal.
Formulario de solicitud.
Registro de una solicitud.
Consulta mediante la referencia.
Panel administrativo y cambios de estado.
Listado de resultados de la API REST.
Prueba de persistencia después de cerrar y abrir la aplicación.
Pruebas de validación con campos obligatorios vacíos o datos
inválidos.
Durante una prueba sin conexión se observó que la vista de datos
externos no terminó de cargar. Esto documenta una incidencia de
conectividad, pero no demuestra por sí solo que la aplicación muestre un
mensaje de error propio ni que el botón de reintento funcione. Esas
condiciones solo deben declararse como verificadas si se probaron por
separado.
10. Investigación técnica adicional
10.1. Consumo asíncrono de servicios REST
Una aplicación móvil que consume servicios REST debe enviar una
solicitud HTTP, comprobar el resultado y procesar el cuerpo de la
respuesta. Cuando el servicio devuelve JSON, los datos pueden
convertirse a estructuras de Dart y presentarse en los componentes de la
interfaz.
El uso de `async` y `await` permite expresar de forma clara el flujo de
operaciones asíncronas. Es importante contemplar distintos resultados de
la comunicación: una respuesta satisfactoria, una respuesta HTTP no
satisfactoria y errores de conectividad. La interfaz debería informar al
usuario del estado de la operación y ofrecer un nuevo intento cuando
corresponda. En este proyecto, el comportamiento exacto del mensaje de
error y del reintento debe comprobarse en el código y mediante una
prueba.
10.2. Persistencia local
`SharedPreferences` es apropiado para preferencias y datos sencillos.
Para aplicaciones que requieran consultas complejas, relaciones entre
entidades o grandes volúmenes de registros, conviene evaluar una base de
datos local estructurada.
Si las solicitudes debieran compartirse entre varios usuarios o
dispositivos, también sería necesario diseñar un backend y definir
medidas de autenticación, autorización y protección de datos.
10.3. Fuentes bibliográficas
Flutter. (s. f.). Fetch data from the internet.
https://docs.flutter.dev/cookbook/networking/fetch-data
Dart. (s. f.). Asynchronous programming: futures, async, await.
https://dart.dev/language/async
Flutter. (s. f.). JSON and serialization.
https://docs.flutter.dev/data-and-backend/serialization/json
Flutter packages. (s. f.). shared_preferences.
https://pub.dev/packages/shared_preferences
JSONPlaceholder. (s. f.). Guide.
https://jsonplaceholder.typicode.com/guide/
11. Repositorio, versión y colaboración
Repositorio: TecnoServicios en
GitHub
Versión indicada: `v1.0.0`
Publicaciones: Consultar GitHub
Releases
La actividad académica exige colaboración con dos compañeros, incluyendo
issues, mejoras en ramas, Pull Requests, revisiones y commits. Este
README no sustituye esas acciones.
Para completar esta sección, incorpora únicamente datos reales:
Nombres y perfiles de los dos compañeros.
Enlaces a los issues creados.
Pull Requests enviados y recibidos.
Revisiones realizadas.
Evidencias de commits y cambios integrados.
No se deben inventar nombres, enlaces ni contribuciones. Si la versión
`v1.0.0` y su APK ya están publicados, añade el enlace directo a la
publicación comprobada. No indiques que existe un APK publicado si no
está disponible en GitHub Releases.
12. Declaración de uso de inteligencia artificial
Se utilizaron herramientas de inteligencia artificial como apoyo para
organizar ideas, mejorar la redacción técnica y preparar explicaciones
para la documentación. El autor debe revisar el contenido, comprobar que
corresponde al código real y declarar el uso de estas herramientas
conforme a las indicaciones del docente.
La responsabilidad sobre el código, las pruebas y la entrega final
corresponde al estudiante. Esta declaración debe revisarse, completarse
y firmarse por el autor si así lo exige la consigna académica.
Autor: Robinson Eduardo Suárez Luna  
Fecha: ____________________  
Firma: ____________________
13. Licencia y alcance
Proyecto académico desarrollado con fines de aprendizaje. La API
JSONPlaceholder proporciona datos de demostración; por tanto, esos datos
no representan solicitudes reales de atención al cliente.
La aplicación no debe presentarse como un sistema de producción
conectado a una plataforma real sin implementar un backend, controles de
seguridad, autenticación y almacenamiento apropiados.
Proyecto académico desarrollado con fines de aprendizaje. La API JSONPlaceholder proporciona datos de demostración; por tanto, esos datos no representan solicitudes reales de atención al cliente. La aplicación no debe presentarse como un sistema de producción conectado a una plataforma real sin implementar un backend, controles de seguridad, autenticación y almacenamiento apropiados.
