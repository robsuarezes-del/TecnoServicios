# SuarezNet — Aplicación de soporte técnico

## 1. Descripción del proyecto

SuarezNet es una aplicación móvil desarrollada con Flutter y Dart para gestionar solicitudes de soporte técnico. Su objetivo es facilitar el registro, la consulta y el seguimiento de incidencias relacionadas con equipos informáticos, redes e internet, cámaras de seguridad, impresoras y sistemas.

La aplicación permite registrar una solicitud, generar un número de referencia, consultar su estado y administrar las solicitudes registradas.

## 2. Objetivo general

Desarrollar una aplicación con Flutter que permita gestionar solicitudes de soporte técnico mediante una interfaz sencilla, navegación entre pantallas, consumo de una API REST, validación de formularios y almacenamiento local de información.

## 3. Tecnologías utilizadas

- **Flutter:** framework para el desarrollo de la aplicación.
- **Dart:** lenguaje de programación.
- **Git:** sistema de control de versiones.
- **GitHub:** alojamiento del código fuente y gestión de cambios.
- **HTTP:** consumo de servicios web mediante solicitudes HTTP.
- **JSONPlaceholder:** API REST de prueba utilizada para demostrar la obtención de datos.
- **SharedPreferences:** almacenamiento local de las solicitudes registradas.
- **Material Design:** componentes visuales para la interfaz.

## 4. Funcionalidades principales

### 4.1. Pantalla principal

Presenta el menú de navegación de SuarezNet y permite acceder a las diferentes funcionalidades de la aplicación.

### 4.2. Registro de solicitudes

Permite registrar una solicitud de soporte técnico mediante un formulario. El usuario puede introducir su nombre, seleccionar el servicio, indicar el tipo de problema y escribir una descripción de la incidencia.

Al enviar el formulario, la aplicación guarda la solicitud, genera un número de referencia y muestra una confirmación del registro.

### 4.3. Consulta de solicitudes

Permite buscar una solicitud mediante su número de referencia y consultar la información registrada y su estado actual.

### 4.4. Contacto

Presenta los datos de contacto y el horario de atención para facilitar la comunicación con el servicio de soporte.

### 4.5. Catálogo de servicios

Muestra las categorías de servicios disponibles, como mantenimiento de ordenadores, redes e internet, cámaras de seguridad, impresoras, programas y sistemas, y soporte técnico general.

### 4.6. Panel de administración

Permite visualizar las solicitudes guardadas localmente y actualizar su estado entre las opciones disponibles:

- Pendiente.
- En proceso.
- Resuelta.

### 4.7. Consulta de datos mediante una API REST

La aplicación incluye una pantalla para obtener información de una API externa mediante el paquete `http`. Los resultados se presentan en una lista dinámica.

La integración contempla estados de carga, mensajes de error y la posibilidad de volver a intentar la consulta.

**Nota:** los datos obtenidos de JSONPlaceholder son datos de demostración y no representan solicitudes reales de clientes.

## 5. Organización del código

El proyecto utiliza una estructura organizada por responsabilidades:

```text
lib/
├── main.dart
├── models/
│   └── support_request.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── support_form_screen.dart
│   ├── consult_request_screen.dart
│   ├── contact_screen.dart
│   ├── services_screen.dart
│   ├── admin_dashboard_screen.dart
│   └── api_requests_screen.dart
├── widgets/
│   └── support_form_fields.dart
└── request_storage.dart

assets/
└── suareznet.png
```

La carpeta `models` contiene el modelo de datos de las solicitudes. La carpeta `services` gestiona el consumo de la API. La carpeta `screens` contiene las pantallas y `widgets` reúne componentes reutilizables. El archivo `request_storage.dart` gestiona el almacenamiento local.

## 6. Consumo de la API REST

Para demostrar la comunicación con un servicio externo se utiliza la API de prueba JSONPlaceholder.

Endpoint utilizado:

`https://jsonplaceholder.typicode.com/posts?_limit=10`

La aplicación realiza solicitudes HTTP asíncronas y procesa la respuesta en formato JSON. Los datos recibidos se convierten en objetos del modelo utilizado por la aplicación para mostrarlos en pantalla.

La implementación contempla la gestión de errores y los estados de carga durante la consulta.

Documentación de la API: https://jsonplaceholder.typicode.com/

## 7. Modelo de datos

El modelo `SupportRequest` representa la información de una solicitud de soporte técnico.

Entre sus responsabilidades se encuentran:

- Representar los datos de una solicitud.
- Convertir información JSON en objetos mediante `fromJson`.
- Convertir objetos a JSON mediante `toJson`, cuando corresponde.
- Mantener una estructura de datos organizada y compatible con la seguridad de tipos de Dart.

## 8. Almacenamiento local

La aplicación utiliza `SharedPreferences` para conservar localmente las solicitudes registradas.

Esto permite consultar las solicitudes y gestionar sus estados desde el panel de administración. La información se almacena en el dispositivo y no debe confundirse con una base de datos remota compartida entre varios usuarios.

## 9. Validación y manejo de errores

El formulario incorpora validaciones para evitar el registro de información incompleta. Además, la aplicación contempla mensajes de confirmación y manejo de excepciones durante el registro.

En la pantalla de consultas a la API se muestran indicadores de carga, mensajes de error y una opción para volver a realizar la solicitud.

## 10. Instalación y ejecución

### Requisitos previos

- Tener instalado Flutter y el SDK de Dart.
- Disponer de Git.
- Tener un editor compatible, como Visual Studio Code o Android Studio.
- Contar con conexión a internet para consultar la API externa.

### Clonar el repositorio

```bash
git clone https://github.com/robsuarezes-del/TecnoServicios.git
cd TecnoServicios
```

### Instalar las dependencias

```bash
flutter pub get
```

### Verificar el proyecto

```bash
flutter analyze
```

### Ejecutar la aplicación

```bash
flutter run
```

Los comandos deben ejecutarse desde la carpeta raíz del proyecto, donde se encuentra `pubspec.yaml`.

## 11. Control de versiones con Git y GitHub

El código fuente se encuentra alojado en un repositorio público de GitHub.

Repositorio: https://github.com/robsuarezes-del/TecnoServicios

Durante el desarrollo se utilizan commits para registrar los cambios realizados. Las ramas permiten trabajar en mejoras sin modificar directamente la rama principal `main`.

Las mejoras se pueden presentar mediante Pull Requests para revisar los cambios antes de incorporarlos a la rama principal.

## 12. Pruebas y evidencias

Para documentar el funcionamiento del proyecto se recopilarán evidencias de las siguientes operaciones:

1. Visualización del menú principal.
2. Registro de una solicitud de soporte técnico.
3. Generación y visualización del número de referencia.
4. Consulta de una solicitud registrada.
5. Actualización del estado desde el panel de administración.
6. Consulta de información de la API REST.
7. Persistencia de los datos después de cerrar y volver a abrir la aplicación.
8. Manejo de estados de carga y errores.
9. Historial de commits, ramas y Pull Requests.

Las capturas y los resultados de las pruebas se incorporarán al informe de evidencias de la actividad.

## 13. Investigación técnica adicional

Esta sección se completará con la técnica adicional investigada e implementada para la actividad integradora. Se documentarán el problema que resuelve, la configuración necesaria, el fragmento de código explicado, las dificultades encontradas y al menos tres fuentes de consulta.

## 14. Uso de inteligencia artificial

Si se utilizaron herramientas de inteligencia artificial durante el desarrollo, se declarará su utilización de acuerdo con las instrucciones del docente, indicando las tareas en las que se emplearon y las modificaciones realizadas por el estudiante.

## 15. Autoría

**Proyecto:** SuarezNet — Aplicación de soporte técnico.

**Estudiante:** Robinson Eduardo Suárez Luna.

**Institución:** Universidad Tecnológica ECOTEC.

**Tecnologías principales:** Flutter y Dart.

---

Proyecto académico desarrollado como parte de la actividad integradora de programación para dispositivos móviles.
