## 5.1. Software Configuration Management.

Durante el desarrollo de Tri-Aid se gestionaron múltiples elementos como prototipos, documentación UX, diagramas de arquitectura, código fuente y versiones del sistema. Para ello, se utilizaron herramientas colaborativas que facilitaron el trabajo en equipo y permitieron llevar un control adecuado de los cambios realizados en cada uno de los productos de la solución.

### 5.1.1. Software Development Environment Configuration.

El entorno de desarrollo del proyecto fue configurado utilizando herramientas digitales basadas en la nube y de escritorio, las cuales permitieron el trabajo colaborativo y la integración de las distintas fases del desarrollo de la plataforma.

### GitHub

Utilizado como repositorio principal para la gestión del código fuente, control de versiones y trabajo colaborativo entre los integrantes del equipo mediante GitFlow.

[GitHub](https://github.com/)

<p align="center">
<img src="../assets/development_environment/Github.png"/>
</p>

### Uxpressia

Herramienta utilizada para la elaboración de entregables UX como user personas, user task matrix, journey maps, empathy maps e impact map.

[UXPressia](https://uxpressia.com/)

<p align="center">
  <img src="../assets/development_environment/Uxpressia.png" width="500"/>
</p>

### Miro

Plataforma empleada para la elaboración del Big Picture EventStorming y el Design-Level EventStorming, permitiendo la colaboración del equipo en el modelado del dominio.

[Miro](https://miro.com/)

<p align="center">
  <img src="../assets/development_environment/Miro.png" width="500"/>
</p>

### Figma

Herramienta utilizada para la elaboración de wireframes, mockups y prototipos de la Landing Page y de las aplicaciones web (Panel de Triaje y Portal del Paciente).

[Figma](https://www.figma.com/)

<p align="center">
  <img src="../assets/development_environment/Figma.png" width="500"/>
</p>

### Rider

IDE de JetBrains utilizado para desarrollar los Web Services de Tri-Aid en C# con ASP.NET Core y Entity Framework Core. Permitió compilar y ejecutar la solución .NET, probar los endpoints con la documentación de Scalar y gestionar las ramas de GitFlow desde el propio entorno.

[Rider](https://www.jetbrains.com/rider/download/)

<p align="center">
  <img src="../assets/development_environment/Rider.png" width="500"/>
</p>

### WebStorm

IDE de JetBrains utilizado para desarrollar la Web Application en Vue y la Landing Page en HTML, CSS y JavaScript, así como para editar la documentación del informe en Markdown. Facilitó la ejecución local de la aplicación, la depuración en el navegador y la integración con el repositorio del proyecto.

[WebStorm](https://www.jetbrains.com/webstorm/download/)

<p align="center">
  <img src="../assets/development_environment/WebStorm.png" width="500"/>
</p>

### Meet

Herramienta de comunicación utilizada para la coordinación del equipo durante el desarrollo del proyecto. A través de reuniones virtuales se realizaron los Sprint Planning, los seguimientos de avances y la toma de decisiones.

[Meet](https://meet.google.com/)

<p align="center">
  <img src="../assets/development_environment/Meet.png" width="500"/>
</p>

## 5.1.2 Source Code Management

La gestión del código fuente del proyecto se realizó mediante la plataforma GitHub, la cual fue utilizada como sistema de control de versiones para organizar y dar seguimiento a todos los cambios realizados durante el desarrollo.

El proyecto cuenta con un repositorio por cada producto de la solución, además del repositorio del informe:

- Repositorio del informe (documentación): https://github.com/upc-pre-1ASI0730-2620-8155-SoliDevs/project-report
- Repositorio de la Landing Page: https://github.com/upc-pre-1ASI0730-2620-8155-SoliDevs/landing-page
- Repositorio de los Web Services: https://github.com/upc-pre-1ASI0730-2620-8155-SoliDevs/triaid-platform
- Repositorio de la Frontend Web Application: https://github.com/upc-pre-1ASI0730-2620-8155-SoliDevs/SoliDevs-WebApplication_Tri-aid

En el repositorio del informe se gestionaron todos los avances relacionados a la documentación del proyecto. En el repositorio de la Landing Page se desarrolló el sitio de presentación del producto, en el de los Web Services la API REST en ASP.NET Core organizada por bounded contexts, y en el de la Frontend Web Application la aplicación en Vue que usa el personal de triaje, junto con el portal del paciente.

### GitFlow Workflow

Para la organización del desarrollo se implementó el modelo GitFlow como estrategia de control de versiones. Este modelo permitió estructurar el trabajo del equipo y mantener un flujo ordenado de integración.

Las ramas utilizadas en el proyecto fueron:

- **main**: contiene la versión estable del proyecto.
- **develop**: rama principal de trabajo donde se integran los avances del equipo.
- **release**: rama que se crea desde develop para preparar una nueva versión; al cerrarse se integra a main y la versión se marca con un tag.
- **hotfix**: rama que se crea desde main para corregir un error urgente en producción; al cerrarse se integra a main y a develop.

La rama develop fue utilizada como base para el desarrollo continuo del proyecto, permitiendo consolidar los cambios antes de integrarlos a la versión final.

Adicionalmente, para el desarrollo de nuevas funcionalidades se utilizaron ramas tipo feature, siguiendo buenas prácticas de control de versiones. Cada funcionalidad o sección del informe se desarrolló en su propia rama y se integró mediante merge al finalizar.

### Convenciones de Ramas

Se estableció la siguiente convención para la creación de ramas:

- Feature branches:
  feature/nombre-funcionalidad

Ejemplos reales del proyecto:
feature/cap4-design-level-eventstorming  
feature/cap4-database-design  
feature/cap4-3-landing-ui  

Estas ramas permitieron desarrollar cada funcionalidad y sección de manera independiente sin afectar la estabilidad del proyecto.

- Release branches:
  release/número-de-versión

Ejemplos reales del proyecto:
release/v1.0.0 y release/2.0.0 en los Web Services  
release/v3.0.0 y release/4.0.0 en la Frontend Web Application  

- Hotfix branches:
  hotfix/número-de-versión

Esta convención queda definida para corregir errores urgentes en producción; durante el proyecto no fue necesario crear ninguna rama de este tipo.

### Semantic Versioning

Para el control de versiones del proyecto se adoptó el uso de Semantic Versioning (SemVer), siguiendo la estructura:

vMAJOR.MINOR.PATCH

Donde:
- MAJOR: cambios importantes o incompatibles  
- MINOR: nuevas funcionalidades  
- PATCH: corrección de errores  

Ejemplos reales del registro de versiones del informe:
v0.1.0 (creación del repositorio)  
v1.0.0 (primer release del front-matter)  
v2.0.0 (entrega del TB1)  
v3.0.0 (entrega del AV2)  

Ejemplos reales de los releases de los productos:
v1.0.0 y v2.0.0 de los Web Services  
v3.0.0 y v4.0.0 de la Frontend Web Application  

Esto permite mantener un control claro sobre la evolución del proyecto.

### Conventional Commits

Para estandarizar los mensajes de commits, se aplicó la convención de Conventional Commits, lo que permitió mejorar la organización y trazabilidad del repositorio.

Los tipos de commits utilizados fueron:

- feat: nuevas funcionalidades  
- docs: cambios en documentación  
- fix: corrección de errores  
- chore: tareas menores o mantenimiento  

Ejemplos reales del proyecto:

docs: add design-level event storming captures  
docs: add chapter 4.7 object-oriented design  
docs: add subscription management user stories (EP09, US51-53)  
feat: add landing page deployment configuration  
chore: update repository structure  

<p align="center">
  <img src="../assets/development_environment/ConventionalCommits.png" width="700"/>
</p>

<p align="center">
Historial de commits del repositorio, evidenciando el uso de Conventional Commits y el trabajo colaborativo de los integrantes del equipo.
</p>

El uso de estas convenciones permitió identificar fácilmente el tipo de cambio realizado en cada commit y mejorar la colaboración entre los integrantes del equipo.

## 5.1.3 Source Code Style Guide & Conventions

Con el objetivo de garantizar la consistencia, legibilidad y mantenibilidad del proyecto, el equipo definió una guía de estilo basada en las tecnologías utilizadas en la solución: HTML, CSS y JavaScript en la Landing Page, Vue en la Frontend Web Application, C# con ASP.NET Core en los Web Services, Gherkin en las User Stories y Markdown en la documentación del informe. Para todos los lenguajes se usa la nomenclatura en inglés.

Esta guía establece estándares que permiten mantener un código limpio, organizado y comprensible para todos los integrantes del equipo.

### HTML

Para la estructura del documento HTML se establecieron las siguientes convenciones:

- Uso de etiquetas en minúsculas (lowercase)
- Correcto cierre de todos los elementos HTML
- Uso de etiquetas semánticas como `header`, `nav`, `main`, `section` y `footer`
- Inclusión de atributos `alt` en imágenes para mejorar la accesibilidad
- Estructuración jerárquica del contenido

Ejemplo:

```html
<section>
  <h1>Triaje más rápido. Detección temprana.</h1>
  <p>Plataforma de triaje asistido por IoT</p>
</section>
```

### CSS

Para los estilos del sistema se definieron las siguientes convenciones:

- Uso de kebab-case para nombres de clases
- Nombres descriptivos según la funcionalidad del elemento
- Reutilización de clases para evitar duplicidad
- Organización de estilos en archivos CSS independientes

Ejemplo:

```css
.hero-section {
  background-color: #1B4F8A;
  color: #ffffff;
}
```

### JavaScript

Para la lógica del cliente se definieron las siguientes convenciones:

- Uso de const y let en lugar de var
- Nombres de funciones y variables en camelCase
- Organización del código en módulos independientes
- Comentarios solo cuando la lógica lo requiera

### Vue

Para la Frontend Web Application se aplicaron las siguientes convenciones, consistentes con la Vue Style Guide:

- Componentes de un solo archivo (`.vue`) con `<script setup>` y Composition API
- Nombres de archivos en kebab-case, por ejemplo `patient-list.vue` e `incidents-center-view.vue`
- Organización de carpetas por bounded context y por capas: `domain`, `application`, `infrastructure` y `presentation`
- Sufijos que indican el rol del archivo, por ejemplo `incident.entity.js`, `incident-store.js` e `incidents-api.js`
- Textos de la interfaz centralizados en archivos de idioma (`es.json` y `en.json`)

### C# (ASP.NET Core)

Para los Web Services se aplicaron las siguientes convenciones, consistentes con las C# Coding Conventions y las Microsoft ASP.NET Core Coding Guidelines:

- PascalCase para namespaces, clases, records, métodos y propiedades; camelCase para parámetros y variables locales
- Namespaces que reflejan el bounded context y la capa, por ejemplo `TriAidPlatform.API.Iam.Interfaces.Rest`
- Sufijos según el rol de cada clase: `Command`, `Resource`, `Assembler`, `Repository`, `CommandService`, `QueryService` y `Controller`
- Comandos y resources como `record`, por ejemplo `CreateDeviceCommand` y `DeviceResource`
- Métodos asíncronos de los repositorios con el sufijo `Async`, por ejemplo `FindByIdAsync`, y método `Handle` en los servicios para atender cada comando o consulta
- Tablas y columnas de la base de datos en snake_case mediante la convención configurada en Entity Framework Core
- Documentación de controladores y endpoints con comentarios que usan las etiquetas `<summary>`, `<param>` y `<returns>`

Ejemplo:

```csharp
public record CreateDeviceCommand(
    string? SerialNumber,
    EDeviceType Type,
    string Model,
    bool Online,
    DateTime? LastUse,
    string? Institution);
```

### Gherkin

Para los criterios de aceptación de las User Stories se aplicaron las siguientes convenciones, consistentes con las Gherkin Conventions for Readable Specifications:

- Cada criterio se escribe como un escenario numerado con un título corto
- Estructura Dado que / Cuando / Entonces para el contexto, la acción y el resultado esperado
- Cada escenario tiene un solo Dado que, un solo Cuando y un solo Entonces, de modo que describe un único comportamiento

### Markdown (documentación)

Para la documentación del informe se definieron las siguientes convenciones:

- Estructura de encabezados jerárquica según la numeración del statement
- Imágenes referenciadas desde la carpeta de assets del reporte
- Tablas en HTML para los artefactos que lo requieren (Product Backlog, User Task Matrix)
- Commits de documentación con el tipo docs según Conventional Commits

## 5.1.4. Software Deployment Configuration.

En esta sección se especifica la configuración y los pasos necesarios para el despliegue de los productos digitales de la solución Tri-Aid. El despliegue de la Landing Page, de los Web Services y de la Web Application se ha configurado para garantizar que los cambios realizados en el repositorio de código fuente se reflejen de manera automática en el entorno de producción.

## Despliegue de la Landing Page

1. Se creó el repositorio en GitHub dentro de la organización del equipo SoliDevs, configurado como repositorio público.

<p align="center">
  <img src="../assets/development_environment/repoLanding.png" width="700"/>
</p>

2. El código fuente desarrollado en WebStorm fue sincronizado con la rama main del repositorio mediante comandos de Git.

<p align="center">
  <img src="../assets/development_environment/pagesLanding.png" width="700"/>
</p>

3. Hosting: La visualización del producto se gestiona a través de la infraestructura de GitHub Pages, asegurando que el HTML, CSS y JavaScript de la Landing Page sean accesibles de forma pública una vez realizado el push de los archivos.

<p align="center">
  <img src="../assets/development_environment/deployLanding.png" width="700"/>
</p>

## Despliegue de los Web Services

1. El repositorio `triaid-platform` incluye un `Dockerfile` de dos etapas: la primera usa la imagen `mcr.microsoft.com/dotnet/sdk:10.0` para restaurar y publicar la API en modo Release, y la segunda usa `mcr.microsoft.com/dotnet/aspnet:10.0` para ejecutarla en el puerto que asigna la plataforma mediante la variable `PORT`.

2. En Render se creó un Web Service con entorno Docker conectado al repositorio de GitHub, de modo que cada push a la rama configurada genera un nuevo despliegue. La API queda publicada en https://triaid-api.onrender.com, con su documentación en Scalar.

<p align="center">
  <img src="../assets/endpoints/render_backend.png" width="700"/>
</p>

3. Base de datos: se usa MySQL gestionado en Aiven, accesible por TLS. La cadena de conexión se configura en `ConnectionStrings:DefaultConnection` como variable del servicio, y el esquema y los datos iniciales (planes, especialidades y síntomas) se crean automáticamente al arrancar la API.

<p align="center">
  <img src="../assets/endpoints/db_cloud.png" width="700"/>
</p>

## Despliegue de la Web Application en Firebase Hosting

1. El repositorio `SoliDevs-WebApplication_Tri-aid` incluye el archivo `firebase.json`, que publica la carpeta `dist` generada por Vite y redirige todas las rutas a `index.html` para que funcione como Single Page Application.

2. El archivo `.env.production` define `VITE_TRIAGE_PLATFORM_API_URL` con la URL de los Web Services desplegados en Render, junto con las rutas de cada bounded context, de modo que el código no cambia entre entornos.

3. El build y la publicación se ejecutan con `npm run build` y `firebase deploy --only hosting,database` sobre el proyecto `triaid-solidevs`. La aplicación queda disponible en https://triaid-solidevs.web.app.

## Despliegue de la Web Application en AWS Amplify

1. En la consola de AWS Amplify, en la región N. Virginia (us-east-1), se creó la aplicación `triaid-webapp` y se conectó al repositorio de GitHub de la Web Application, eligiendo la rama `main` como rama de producción.

2. En la configuración de compilación se usó el build de Vite: comando `npm run build` y carpeta de salida `dist`.

3. En Environment variables se agregaron `VITE_TRIAGE_PLATFORM_API_URL`, con la URL de los Web Services, y `node=22`. Con esto, cada release que llega a `main` se despliega automáticamente.

<p align="center">
  <img src="../assets/sprint4/amplify-release.png" width="700"/>
</p>
