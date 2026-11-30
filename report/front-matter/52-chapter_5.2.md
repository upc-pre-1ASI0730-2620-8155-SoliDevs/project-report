## 5.2. Landing Page, Services & Applications Implementation.

La implementación de la Landing Page, los servicios y las aplicaciones web constituye la fase en la que los conceptos definidos en los capítulos anteriores se transforman en un producto funcional. En esta etapa, el equipo traduce los requisitos y especificaciones obtenidos del Process Elicitation en código, cumpliendo las necesidades de los segmentos objetivos: el personal de triaje y los pacientes de emergencias.

### 5.2.1. Sprint 1

El primer sprint del proyecto posee gran importancia en el proceso de desarrollo ágil. A lo largo de este periodo, el equipo se enfocó con mayor énfasis en la implementación de las características fundamentales y de las funcionalidades de mayor prioridad de la planificación inicial, concentrando el esfuerzo en la Landing Page como carta de presentación del producto y en la documentación de arquitectura del Capítulo IV.

#### 5.2.1.1. Sprint Planning 1.

El equipo de Tri-Aid decidió priorizar, estimar y asignar las historias de usuario enfocadas en el desarrollo de la Landing Page, con el fin de asegurar una comunicación clara de la propuesta de valor de la plataforma hacia sus segmentos objetivos.

“Nuestro enfoque está en comunicar de manera clara  y consisa la propuesta de valor de Tri-Aid a través de una Landing Page intuitiva y accesible.
Creemos que esto entrega una comprensión clara de los beneficios y capacidades de la plataforma al personal de triaje y a los pacientes.
Esto se confirmará cuando el personal de triaje y los pacientes puedan navegar por la Landing Page e identificar las funcionalidades principales de Tri-Aid sin requerir asistencia externa.”

| Campo / Sección | Detalle |
| :--- | :--- |
| Sprint # | Sprint 1 |
| Date | 2026-09-12 |
| Time | 8:00 PM |
| Location | Google Meet |
| Prepared By | Alva Ayala, Mitchell Adriano |
| Attendees (to planning meeting) | Alva Ayala, Mitchell Adriano / Castro Solorza, Nicolás Eduardo / Huayta Fuentes, Hernan Gabriel / Ochoa Prado, Enrique Augusto |
| Sprint 1 Review Summary | Al ser el primer sprint del proyecto, no existe revisión de un sprint anterior. El equipo partió de la aprobación del Product Backlog inicial, enfocándose en las Historias de Usuario de la Landing Page: propuesta de valor, beneficios por segmento, planes de suscripción y formulario de contacto. |
| Sprint 1 Retrospective Summary | Al ser el inicio del proyecto, se establecieron las normas de trabajo del equipo: reuniones de seguimiento (Daily Stand-ups) por Google Meet, uso de GitFlow y Conventional Commits para el control de versiones, y comunicación constante para evitar bloqueos en el desarrollo. |
| Sprint 1 Goal | Nuestro enfoque está en presentar con claridad la propuesta de valor de Tri-Aid en la Landing Page: los beneficios para el personal de triaje y para los pacientes, los planes de suscripción y un canal de contacto.<br>Creemos que esto entrega a los hospitales y clínicas la información que necesitan para considerar Tri-Aid en su servicio de emergencias, y a los pacientes una idea clara de cómo la plataforma ordena su atención.<br>Esto se confirmará cuando un visitante pueda recorrer la propuesta de valor, comparar los planes de suscripción y enviar una solicitud de contacto desde la Landing Page sin ayuda del equipo. |
| Sprint 1 Velocity | El equipo ha establecido un Velocity de 11 Story Points, que representa la capacidad máxima de esfuerzo que los developers pueden aceptar de manera realista para este Sprint 1. |
| Sum of Story Points | 11 (US01: 2 · US02: 2 · US03: 2 · US04: 2 · US05: 3) |

#### 5.2.1.2. Aspect Leaders and Collaborators

En esta sección se presenta la matriz de liderazgo y colaboración (LACX), que define los roles de cada integrante del equipo en los distintos aspectos considerados dentro del Sprint.

Los aspectos seleccionados corresponden a las principales áreas del proyecto Tri-Aid, incluyendo el diseño UX/UI, el desarrollo de la Landing Page, la documentación del informe y el modelado del sistema.

| Team Member (Last Name, First Name) | GitHub Username | UX/UI Design | Landing Page | Documentation | Modeling |
|------------------------------------|----------------|-------------|-------------|--------------|----------|
| Alva Ayala, Mitchell Adriano | Upcino | C | L | C | C |
| Castro Solorza, Nicolás Eduardo | NicoCSE | L | C | C | C |
| Huayta Fuentes, Hernan Gabriel | Homesman | C | C | L | L |
| Ochoa Prado, Enrique Augusto | EnriqueO-18 | C | C | C | L |

#### 5.2.1.3. Sprint Backlog 1

El objetivo del presente Sprint fue el diseño y desarrollo de la Landing Page de Tri-Aid, enfocándose en comunicar la propuesta de valor, los beneficios por segmento, los planes de suscripción y el contacto con potenciales clientes institucionales.

Durante este Sprint, el equipo trabajó de manera colaborativa en la construcción de las diferentes secciones de la Landing Page, asegurando una experiencia de usuario clara, intuitiva y alineada con los objetivos del sistema.

<div align="center">
  <img src="../assets/jira/product-backlog-1.png">
  <img src="../assets/jira/product-backlog-2.png">
  <img src="../assets/jira/product-backlog-3.png">
  <img src="../assets/jira/product-backlog-4.png">
  <img src="../assets/jira/product-backlog-5.png">
</div>

Cada historia se descompuso en tareas de ingeniería de 4 a 8 horas, vinculadas con los commits que las implementaron (sección 5.2.3.4). A continuación, se detallan las User Stories priorizadas y sus tareas:

| US Id | Title | Task Id | Task Title | Description | Estimation (Hours) | Assigned To | Status |
|------|------|--------|------------|------------|-------------------|-------------|--------|
| US01 | Propuesta de valor en Landing | T-01 | Diseñar wireframe de la sección hero | Diseñar la sección principal con titular, subtítulo y llamadas a la acción | 1 | Mitchell Alva | Done |
| US01 | Propuesta de valor en Landing | T-02 | Implementar sección hero | Maquetar en HTML/CSS el hero con la propuesta de valor de Tri-Aid | 1 | Mitchell Alva | Done |
| US02 | Beneficios para personal | T-03 | Redactar beneficios del personal de triaje | Definir los mensajes de automatización y reducción de errores para el segmento salud | 1 | Nicolás Castro | Done |
| US02 | Beneficios para personal | T-04 | Diseñar tarjetas de beneficios | Diseñar las tarjetas de beneficios con iconografía para el personal de triaje | 1 | Nicolás Castro | Done |
| US02 | Beneficios para personal | T-05 | Integrar sección en la landing | Integrar la sección de beneficios al layout responsive de la landing | 1 | Nicolás Castro | Done |
| US03 | Beneficios educativos para pacientes | T-06 | Redactar beneficios para pacientes | Definir los mensajes de visibilidad del estado y acompañamiento para el segmento paciente | 1 | Hernan Huayta | Done |
| US03 | Beneficios educativos para pacientes | T-07 | Diseñar sección de beneficios | Diseñar la presentación de beneficios orientados al paciente y su familia | 1 | Hernan Huayta | Done |
| US03 | Beneficios educativos para pacientes | T-08 | Integrar sección responsive | Adaptar la sección de beneficios a móviles y tablets | 1 | Hernan Huayta | Done |
| US04 | Planes de suscripción | T-09 | Diseñar los planes de suscripción | Diseñar los 3 planes (Básico, Institucional, Enterprise) con precios y características | 1 | Enrique Ochoa | Done |
| US04 | Planes de suscripción | T-10 | Implementar toggle mensual/anual | Implementar el conmutador de facturación mensual y anual con descuento | 1 | Enrique Ochoa | Done |
| US05 | Formulario de contacto | T-11 | Diseñar formulario de contacto | Diseñar el formulario con campos de institución, cargo y mensaje | 1 | Mitchell Alva | Done |
| US05 | Formulario de contacto | T-12 | Implementar validación de campos | Validar los campos obligatorios y el formato de correo en el cliente | 1 | Mitchell Alva | Done |
| US05 | Formulario de contacto | T-13 | Implementar mensaje de éxito | Mostrar la confirmación de envío y el canal de respuesta al visitante | 1 | Mitchell Alva | Done |
| US51 | Contratación de plan institucional | T-14 | Definir flujo de contratación | Definir el flujo de contratación de planes institucionales desde el registro hasta la activación | 2 | Hernan Huayta | Done |
| US51 | Contratación de plan institucional | T-15 | Modelar registro de suscripción | Modelar el registro de la suscripción con institución, plan y fecha de renovación | 2 | Hernan Huayta | Done |
| US51 | Contratación de plan institucional | T-16 | Documentar integración con gateway de pagos | Documentar la confirmación del pago mediante el gateway para activar la suscripción | 1 | Enrique Ochoa | Done |
| US52 | Renovación y estado de la suscripción | T-17 | Definir estados de la suscripción | Definir los estados activa, pendiente, en mora y cancelada con sus transiciones | 1 | Enrique Ochoa | Done |
| US52 | Renovación y estado de la suscripción | T-18 | Modelar ciclo de renovación | Modelar la renovación automática anual y las notificaciones previas al vencimiento | 1 | Enrique Ochoa | Done |
| US52 | Renovación y estado de la suscripción | T-19 | Documentar reglas de mora y cancelación | Documentar el tratamiento de pagos rechazados, mora y cancelación del plan | 1 | Enrique Ochoa | Done |
| US53 | Acceso al portal según plan | T-20 | Definir características por plan | Definir las características del portal habilitadas según el plan contratado | 1 | Hernan Huayta | Done |
| US53 | Acceso al portal según plan | T-21 | Modelar acceso condicionado | Modelar el acceso condicionado del personal y pacientes según el plan de la institución | 1 | Hernan Huayta | Done |
| US53 | Acceso al portal según plan | T-22 | Documentar restricciones por plan | Documentar las restricciones y degradación del servicio al vencer el plan | 1 | Enrique Ochoa | Done |

#### 5.2.1.4. Development Evidence for Sprint Review

En esta sección se explican los avances en implementación con relación a los productos de la solución según el alcance del Sprint: Landing Page y documentación de arquitectura del informe. Se presenta la tabla de commits relacionados con la implementación.

| Repository | Branch | Commit Id | Commit Message | Committed on (Date) |
|------------|--------|-----------|----------------|---------------------|
| SoliDevs/project-report | feature/cap4-design-level-eventstorming | 86073d4 | docs: add C4 architecture diagrams with Structurizr DSL | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-design-level-eventstorming | e501858 | docs: add design-level event storming captures | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-design-level-eventstorming | 17be34a | docs: add chapter 4.6 domain-driven software architecture | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-class-diagrams | a8589f2 | docs: add class diagrams sources and renders per bounded context | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-class-diagrams | 5742bc4 | docs: add chapter 4.7 object-oriented design | 16/09/2026 |
| SoliDevs/project-report | feature/cap3-subscription-stories | 49d36ba | docs: add subscription management user stories (EP09, US51-53) | 16/09/2026 |
| SoliDevs/project-report | feature/cap3-product-backlog | 68d6523 | docs: fix epic placement and add subscription stories to product backlog | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-ui-design | cd19c4c | docs: add landing page wireframes | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-ui-design | bd6b993 | docs: add landing page mockups and chapter 4.3 | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-ui-design | 2f2b0a2 | docs: add mockups board | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-2-web-applications-ux | 0dcbbde | docs: add user flow diagram | 16/09/2026 |
| SoliDevs/project-report | feature/cap4-2-web-applications-ux | 79eed33 | docs: add wireflow diagram and chapter 4.4 | 16/09/2026 |
| SoliDevs/project-report | feature/cap5-scm | 4725457 | docs: add chapter 5.1 software configuration management | 16/09/2026 |

#### 5.2.1.5. Execution Evidence for Sprint Review

En esta sección se presentan las evidencias de la ejecución de la Landing Page desarrollada durante el Sprint. Las siguientes capturas muestran la interacción del usuario con las diferentes secciones de la página, permitiendo validar la estructura de información, la propuesta de valor y la navegación definida para Tri-Aid.

**Figura 1. Sección principal de la Landing Page**

<div align="center">
  <img src="../assets/landing/landing-desktop.png" width="700">
</div>

La figura muestra la sección principal de la Landing Page, donde se presenta la propuesta de valor de Tri-Aid junto con los llamados a la acción dirigidos al personal de triaje y a los pacientes.

**Figura 2. Sección About**

<div align="center">
  <img src="../assets/landing/landing-about.png" width="700">
</div>

En esta sección se describe el problema que aborda Tri-Aid y la solución propuesta, permitiendo al visitante comprender el propósito y los beneficios del servicio.

**Figura 3. Sección Features**

<div align="center">
  <img src="../assets/landing/landing-features.png" width="700">
</div>

La figura muestra las principales características de la plataforma: captura automática de signos vitales, clasificación asistida NT-042 y seguimiento del paciente en tiempo real.

**Figura 4. Sección Plans**

<div align="center">
  <img src="../assets/landing/landing-plans-section.png" width="700">
</div>

La figura muestra la sección de planes de suscripción con el toggle de facturación mensual/anual, dirigida a las instituciones de salud interesadas en la plataforma.

**Figura 5. Sección Team**

<div align="center">
  <img src="../assets/landing/landing-team.png" width="700">
</div>

La figura presenta al equipo SoliDevs, responsables del desarrollo de la plataforma.

**Figura 6. Sección Contact**

<div align="center">
  <img src="../assets/landing/landing-contact.png" width="700">
</div>

La figura muestra el formulario de contacto que permite a las instituciones solicitar una demostración del producto.

#### 5.2.1.6. Services Documentation Evidence for Sprint Review

Durante este Sprint el alcance se concentró en la Landing Page, por lo que la documentación de servicios del Web Service (RESTful API) se encuentra planificada para sprints posteriores junto con la implementación de los endpoints definidos en las User Stories US44 a US50. La especificación de dichos endpoints se encuentra definida en el Product Backlog del proyecto.

#### 5.2.1.7. Software Deployment Evidence for Sprint Review.

Esta sección se ha decidido omitir debido a que, para este avance, el equipo se ha enfocado solamente en el diseño y desarrollo de la Landing Page. En futuros entregables se procederá a brindar información más detallada del despliegue de las aplicaciones web y los servicios.

#### 5.2.1.8. Team Collaboration Insights during Sprint

Durante el Sprint 1, la colaboración del equipo se distribuyó entre los cuatro integrantes, cubriendo la implementación de la Landing Page, los wireframes y mockups del Panel de Triaje y del Portal del Paciente, la documentación de arquitectura (Design-Level EventStorming, C4, clases y base de datos) y la gestión del Product Backlog.

<div align="center">
  <img src="../assets/github/TeamCollaborationInsights.png" width="700">
</div>

La evidencia muestra el resumen de contribuciones del repositorio durante el mes de trabajo: 4 autores con commits en el proyecto, evidenciando la participación activa de todos los integrantes del equipo en el desarrollo de los productos de la solución y de la documentación.

### 5.2.2. Sprint 2
El equipo de producto de Tri-Aid durente este segundo sprint decidió construir la aplicación web principal organizando sus procesos clínicos en módulos independientes (Registro de Pacientes, Captura de Signos Vitales, Clasificación de Triaje, Asignación de Especialidades y Alertas), conectados internamente para que la información fluya de forma automática entre pantallas sin depender todavía de un servidor hospitalario real.

#### 5.2.2.1. Sprint Planning 2.

En esta sección se especifican los aspectos principales del Sprint Planning Meeting. El segundo sprint posee gran importancia pues marca el paso del diseño a la implementación: cada integrante asumió el liderazgo de un bounded context, con la meta de que el flujo de atención completo estuviera funcionando sobre el backend simulado al cierre del sprint.

| Campo / Sección | Detalle |
| :--- | :--- |
| Sprint # | Sprint 2 |
| Date | 2026-10-05 |
| Time | 9:00 PM |
| Location | Google Meet |
| Prepared By | Castro Solorza, Nicolás Eduardo |
| Attendees (to planning meeting) | Alva Ayala, Mitchell Adriano / Castro Solorza, Nicolás Eduardo / Huayta Fuentes, Hernan Gabriel / Ochoa Prado, Enrique Augusto |
| Sprint 2 Review Summary | Durante el Sprint 2 se lograron implementar los cinco bounded contexts del producto de punta a punta: registro de pacientes con identidad temporal y regularización, captura y confirmación de signos vitales con dispositivos vinculados, clasificación NT-042 con sugerencia automática del motor de reglas, derivación a especialidades con cola y comprobante, y alertas generadas por valores fuera de rango con reconocimiento y escalamiento. El Product Owner validó el flujo completo funcionando sobre el backend simulado y resaltó como siguiente prioridad el despliegue productivo (Firebase Hosting + API en Render) y la persistencia de la sesión del personal. |
| Sprint 2 Retrospective Summary | El equipo identificó como acierto la decisión de definir la infraestructura compartida (BaseApi/BaseEndpoint y bus de eventos) al inicio del sprint, lo que permitió que los cinco contextos se desarrollaran en paralelo sin bloqueos. Como oportunidad de mejora, se estableció que los contratos de los endpoints (recursos y assemblers) deben acordarse antes de comenzar el desarrollo de cada contexto, para evitar retrabajos de integración; asimismo, se acordó documentar cada contexto con su diagrama de clases y ERD en el mismo sprint en que se implementa. |
| Sprint 2 Goal | Nuestro enfoque está en que el personal de triaje pueda atender a un paciente de principio a fin en la aplicación web: registrarlo, tomar sus signos vitales, clasificar su prioridad con la escala NT-042(Norma Técnica de Salud del MINSA que clasifica la gravedad y prioridad de atención en emergencias.), derivarlo a la especialidad correcta y recibir alertas ante valores críticos.<br>Creemos que esto entrega al personal de triaje menos tiempo de registro y menos errores de transcripción, y a los pacientes una atención ordenada según su gravedad.<br>Esto se confirmará cuando una persona del personal de triaje complete la atención de un paciente, desde su llegada hasta su derivación con comprobante, dentro de la aplicación y sin registros en papel. |
| Sprint 2 Velocity | Para este Sprint 2, evaluando el desempeño previo y la capacidad actual del equipo, se ha establecido un Velocity de 54 Story Points. |
| Sum of Story Points | 54 |

#### 5.2.2.2 Aspect Leaders and Collaborators

En esta sección se presenta la matriz de liderazgo y colaboración (LACX), donde se definen los roles de cada integrante del equipo en los distintos aspectos considerados dentro del Sprint.

Los aspectos seleccionados corresponden a las principales áreas del proyecto Tri-Aid, incluyendo diseño UX/UI, desarrollo de la web application, documentación y modelado del sistema.

| Team Member (Last Name, First Name) | GitHub Username | UX/UI Design | Web Application | Documentation | Modeling |
|------------------------------------|----------------|-------------|-----------------|---------------|----------|
| Alva Ayala, Mitchell Adriano | Upcino | C | C | C | L |
| Castro Solorza, Nicolás Eduardo | NicoCSE | C | C | L | C |
| Huayta Fuentes, Hernan Gabriel | Homesman | C | L | C | C |
| Ochoa Prado, Enrique Augusto | EnriqueO-18 | L | C | C | C |

#### 5.2.2.3. Sprint Backlog 2

El objetivo de este sprint backlog 2 fue designar las tareas de implementación de los bounded contexts de la aplicación web: dominio (entidades, value objects y eventos), capa de aplicación (stores y servicios), infraestructura (recursos, assemblers y API) y presentación (vistas y componentes), además de sus diagramas de clases y de base de datos para el informe.

Durante este Sprint, el equipo trabajó de manera colaborativa y en paralelo —un responsable líder por contexto—, garantizando que el flujo completo de atención quedara operativo e integrado a través del bus de eventos.

Cada historia se descompuso en tareas de ingeniería de 4 a 8 horas, vinculadas con los commits que las implementaron (sección 5.2.3.4). A continuación, se detallan las User Stories priorizadas y sus tareas:

| US Id | Title | Task Id | Task Title | Description | Estimation (Hours) | Assigned To | Status |
|------|------|--------|------------|------------|-------------------|-------------|--------|
| US-09 | Registrar paciente y generar episodio | T-01 | Modelar entidades Patient y Episode | Dominio con identidad temporal, regularización e identificador de episodio diario | 4 | Enrique Ochoa | Done |
| US-09 | Registrar paciente y generar episodio | T-02 | Implementar persistencia de registro | Recursos, assembler y API de patient-registration sobre BaseEndpoint | 4 | Enrique Ochoa | Done |
| US-09 | Registrar paciente y generar episodio | T-03 | Desarrollar vista de registro y ficha por pestañas | Registro con validación, ficha del paciente con signos, datos e historial | 6 | Enrique Ochoa | Done |
| US-12 | Vincular dispositivos al episodio | T-04 | Modelar DeviceLink, DeviceType y VitalsConfirmedEvent | Dominio del contexto vital-signs-capture | 3 | Mitchell Adriano | Done |
| US-12 | Vincular dispositivos al episodio | T-05 | Implementar device-store con inventario persistido | Alta, baja y estado online de dispositivos; picklist solo con dispositivos libres | 4 | Mitchell Adriano | Done |
| US-12 | Vincular dispositivos al episodio | T-06 | Desarrollar vista de dispositivos y panel de vínculo | Inventario, vínculo por episodio y liberación automática al completar derivación | 4 | Mitchell Adriano | Done |
| US-19 | Sugerir prioridad con la escala NT-042 | T-07 | Implementar motor de reglas NT-042 | Clasificación por rangos, valores faltantes y fuera de rango | 5 | Hernan Huayta | Done |
| US-19 | Sugerir prioridad con la escala NT-042 | T-08 | Modelar agregado Classification con estados | PendingConfirmation, Assigned, Overridden, Confirmed | 3 | Hernan Huayta | Done |
| US-21 | Aprobar o modificar la prioridad sugerida | T-09 | Desarrollar vista de clasificación con guía NT-042 | Sugerencia, modificación con justificación y confirmación con tiempo de ciclo | 5 | Hernan Huayta | Done |
| US-30 | Sugerir especialidad según síntomas | T-10 | Implementar catálogo codificado de síntomas | Catálogo ES/EN con restricciones demográficas por especialidad | 4 | Hernan Huayta | Done |
| US-31 | Derivar al paciente a una especialidad | T-11 | Modelar agregado Referral con cambio justificado | Cola por especialidad, estados Referred/InAttention/Attended | 4 | Hernan Huayta | Done |
| US-33 | Emitir comprobante de derivación | T-12 | Implementar voucher con QR y envío por SMS | Voucher dialog con código QR y confirmación de envío | 3 | Hernan Huayta | Done |
| US-38 | Generar alertas por valores fuera de rango | T-13 | Implementar reglas de rangos vitales y generación de alertas | Alertas desde lecturas fuera de rango y clasificaciones I/II | 5 | Nicolás Castro | Done |
| US-38 | Generar alertas por valores fuera de rango | T-14 | Desarrollar centro de alertas con auditoría | Vista cronológica con filtro de rango de fechas y sonido de notificación | 5 | Nicolás Castro | Done |
| US-39 | Reconocer y escalar alertas críticas | T-15 | Implementar reconocimiento y escalamiento a Trauma Shock | Estado persistido de alertas reconocidas y escaladas | 4 | Nicolás Castro | Done |
| US-41 | Ver indicadores del turno en el panel | T-16 | Desarrollar panel con métricas y cola en vivo | Espera promedio, alertas activas, atendidos y dispositivos de la sala | 4 | Mitchell Adriano | Done |
| US-42 | Consultar reportes del turno | T-17 | Desarrollar vista de reportes con registros de atención | Atenciones, alertas y métricas del turno consolidadas | 3 | Enrique Ochoa | Done |
| US-44 | Soportar internacionalización ES/EN | T-18 | Integrar i18n en todas las vistas del panel | Diccionarios ES/EN y selector de idioma persistente | 3 | Enrique Ochoa | Done |
| US-45 | Desplegar la aplicación | T-19 | Configurar Firebase Hosting y API en Render | Hosting SPA, reglas de base de datos, API json-server persistente y variables de entorno | 4 | Hernan Huayta | Done |
| US-45 | Desplegar la aplicación | T-20 | Documentar endpoints y diagramas por contexto | Secciones 4.7, 4.8 y documentación de servicios del sprint | 3 | Nicolás Castro | Done |

#### 5.2.2.4. Development Evidence for Sprint Review

| Repository | Branch | Commit Ids | Commit Message | Commit Message Body | Committed on (Date) |
|------------|--------|-----------|----------------|---------------------|---------------------|
| SoliDevs-WebApplication_Tri-aid | feature/patient-registration | 0fd229e | fix(patient-file): declare missing linkErr ref (link selector fully functional) |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | f8fa668 | feat(vital-signs): device link/unlink fixes and auto release on referral completion |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | dc03643 | feat(specialty-assignment): suggest validation fix and referral completion closure |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | 97bfd4c | feat(triage): out-of-range vital alert generation on classification confirm |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | 9296a91 | feat(alerting): GSAP animations, escalation to Trauma Shock and clinical alert rules |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | 7981299 | style(layout): responsive shell and hamburger drawer |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | b5db530 | Merge pull request #3 from feature/triage-alerts-ux |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/triage-alerts-ux | 88627ee | chore: firebase hosting config and RTDB production env |  | 05/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/alerts-ux-polish | 99967f8 | feat(alerting): bell loads persisted alerts and maps them with pushAlerts |  | 06/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feature/alerts-ux-polish | d01850b | feat(triage): priority pill uses classification level color |  | 06/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feat/patient-domain | 42b8735 | refactor(shared): move triage-level to shared kernel, breaks domain-to-domain coupling |  | 06/10/2026 |
| SoliDevs-WebApplication_Tri-aid | feat/patient-domain | 661ff6a | feat(patient-registration): add domain layer with Patient and Episode aggregates |  | 06/10/2026 |
| SoliDevs-WebApplication_Tri-aid | develop | 31b20da | Merge branch 'feat/patient-domain' into develop |  | 06/10/2026 |

#### 5.2.2.5. Execution Evidence for Sprint Review

En esta sección se presentan evidencias de la ejecución de la web application desarrollada durante el Sprint. Las siguientes capturas corresponden a la aplicación desplegada en https://triaid-solidevs.web.app, conectada a la API REST desplegada en https://triaid-api.onrender.com.

**Figura 1. Panel de triaje (Cola de triaje)**

<div align="center">
  <img src="../assets/web_applications/cap1-panel.png">
</div>

La figura muestra el panel principal del personal de salud: pacientes en espera, alertas activas del turno, espera promedio y atendidos, junto a la lista de espera de admisión ordenada por prioridad (escala NT-042) con acciones directas por paciente (ver ficha, clasificar, regularizar, comprobante) y el estado de los dispositivos de medición de la sala.

**Figura 2. Registro de paciente**

<div align="center">
  <img src="../assets/web_applications/cap2-registro.png">
</div>

La figura representa el formulario de registro de pacientes: datos de identidad (DNI, CE, PAS o identidad temporal), datos de llegada y generación automática del episodio de atención con identificador diario, que habilita el flujo de triaje.

**Figura 3. Ficha del paciente y captura de signos vitales**

<div align="center">
  <img src="../assets/web_applications/cap4-ficha.png">
</div>

La figura muestra la ficha del paciente con el panel de captura de signos vitales: los dispositivos vinculados al episodio permiten la lectura automática (o el ingreso manual ante dispositivos desconectados), con confirmación de las lecturas que dispara el evento VitalsConfirmedEvent hacia los contextos de triaje y alertas.

**Figura 4. Clasificación de prioridad (NT-042)**

<div align="center">
  <img src="../assets/web_applications/cap3-triaje.png">
</div>

La figura presenta la clasificación de prioridad: el motor de reglas NT-042 sugiere el nivel a partir de los signos vitales confirmados, el personal puede aprobar la sugerencia o modificarla con justificación, y el tiempo de ciclo del triaje se registra al confirmar.

**Figura 5. Derivación a especialidad y comprobante**

<div align="center">
  <img src="../assets/web_applications/cap4-derivacion.png">
</div>

La figura muestra la derivación: sugerencia de especialidad a partir de los síntomas codificados, cambio de especialidad con justificación, cola por especialidad en vivo y comprobante de derivación con código QR y envío por SMS.

**Figura 6. Centro de alertas**

<div align="center">
  <img src="../assets/web_applications/cap5-alertas.png">
</div>

La figura presenta el centro de alertas: alertas generadas automáticamente por valores fuera de rango y clasificaciones de alta prioridad, con reconocimiento, escalamiento (Trauma Shock), auditoría cronológica del turno y filtro por rango de fechas.

**Figura 7. Dispositivos de medición**

<div align="center">
  <img src="../assets/web_applications/cap6-dispositivos.png">
</div>

La figura muestra el inventario de dispositivos de medición: alta y baja de instrumentos, estado online/offline persistente y última hora de uso; los dispositivos libres pueden vincularse al episodio del paciente desde la ficha.

A continuación, se elaboró una explicación de forma audiovisual que detalla cada funcionalidad descrita en este segundo sprint: (enlace pendiente de publicación)

#### 5.2.2.6. Services Documentation Evidence for Sprint Review

En el alcance del presente Sprint 2, el equipo no ha implementado un Web Service propio con documentación OpenAPI/Swagger, dado que el backend formal en ASP.NET Core corresponde a un entregable posterior. Sin embargo, la Frontend Web Application consume una API REST simulada (json-server en desarrollo y Firebase Realtime Database en despliegue) que expone los recursos de cada bounded context bajo el mismo contrato REST, accedida a través de las clases BaseApi, BaseEndpoint y las APIs de cada contexto, con las rutas configuradas en las variables de entorno (.env.development / .env.production):

**API simulada — recursos por bounded context**

URL base (desarrollo): `http://localhost:3900/api/v1` · URL base (producción): `https://triaid-api.onrender.com/api/v1`

| Endpoint | Verbo HTTP | Bounded Context | Descripción | Parámetros | Response ejemplo |
|----------|-----------|-----------------|-------------|------------|------------------|
| `/patients` | GET | Patient Registration | Lista de pacientes registrados | — | Array de Patient (id, docType, dni, names, surnames, birth, sex, phone, address) |
| `/patients` | POST | Patient Registration | Registra un paciente nuevo | Body: objeto Patient sin id | Patient creado con id asignado |
| `/patients/{id}` | PUT | Patient Registration | Actualiza datos de contacto del paciente | `id`: int · Body: objeto Patient | Patient actualizado |
| `/episodes` | GET | Patient Registration | Lista de episodios de atención | — | Array de Episode (id, key, arrival, vitals, confirmed, vitalsConfirmedAt, referred) |
| `/episodes/{id}` | PUT | Patient Registration / Vital Signs Capture | Actualiza el episodio (signos vitales y confirmación) | `id`: string · Body: objeto Episode | Episode actualizado |
| `/devices` | GET | Vital Signs Capture | Inventario de dispositivos de medición | — | Array de Device (id, type, model, online, lastUse, linkedEpisode) |
| `/devices` | POST | Vital Signs Capture | Registra un dispositivo nuevo | Body: objeto Device sin id | Device creado |
| `/devices/{id}` | PUT | Vital Signs Capture | Actualiza estado y vínculo del dispositivo | `id`: int · Body: objeto Device | Device actualizado |
| `/devices/{id}` | DELETE | Vital Signs Capture | Retira un dispositivo del inventario | `id`: int | Objeto eliminado |
| `/triage-classifications` | GET | Triage Classification | Clasificaciones de triaje registradas | `?episodeId=` opcional | Array de Classification (id, episodeId, level, suggestedLevel, state, justification, suggestedAt, confirmedAt) |
| `/triage-classifications` | POST | Triage Classification | Registra la clasificación del episodio | Body: objeto Classification sin id | Classification creada |
| `/triage-classifications/{id}` | PUT | Triage Classification | Actualiza estado de la clasificación (aprobada, modificada, confirmada) | `id`: string · Body: objeto Classification | Classification actualizada |
| `/specialties` | GET | Specialty Assignment | Catálogo de especialidades disponibles | — | Array de Specialty (id, key, name, room, active) |
| `/referrals` | GET | Specialty Assignment | Derivaciones registradas | `?episodeId=` opcional | Array de Referral (id, episodeId, specialty, room, queuePosition, state, changeReason, referredAt) |
| `/referrals` | POST | Specialty Assignment | Registra la derivación del paciente | Body: objeto Referral sin id | Referral creada |
| `/referrals/{id}` | PUT | Specialty Assignment | Actualiza la derivación (cambio de especialidad, atención) | `id`: int · Body: objeto Referral | Referral actualizada |
| `/vouchers` | GET | Specialty Assignment | Comprobantes de derivación emitidos | — | Array de Voucher (id, referralId, qrCode, channel, sentAt) |
| `/vouchers` | POST | Specialty Assignment | Emite el comprobante de la derivación | Body: objeto Voucher sin id | Voucher creado |
| `/alerts` | GET | Alerting | Alertas del turno | — | Array de Alert (id, patientName, priority, vitalSign, value, safeRange, severity, time, acknowledgedAt, escalatedAt, escalatedTo) |
| `/alerts` | POST | Alerting | Registra una alerta generada | Body: objeto Alert sin id | Alert creada |
| `/alerts/{id}` | PUT | Alerting | Actualiza el estado de la alerta (reconocida, escalada) | `id`: int · Body: objeto Alert | Alert actualizada |
| `/symptoms` | GET | Specialty Assignment | Catálogo codificado de síntomas (ES/EN) | — | Array de síntomas con especialidad sugerida |

**Multi-tenancy de los recursos clínicos.** Los registros clínicos (patients, episodes, devices, triage-classifications, referrals, vouchers y alerts) se etiquetan con la institución del personal autenticado en el momento de su creación, y toda consulta se filtra por institución dentro de `BaseEndpoint` (parámetro `tenantScoped`), de modo que una institución nunca accede a los datos de otra. Los catálogos de plataforma (plans, specialties, symptoms) y las cuentas de usuario permanecen globales. Cuando el backend formal en ASP.NET Core aplique el aislamiento desde el token de sesión, este filtro en cliente se mantiene como verificación UX sin cambio alguno en las vistas.

**Gateway de pagos simulado.** El bounded context de Subscription interactúa con el gateway de pagos a través de un puerto desacoplado de la implementación. La implementación actual simula la autorización y el rechazo de cargos, lo que permite demostrar los flujos de activación, reintento, renovación y cobro automático al término de la prueba gratuita sin depender de un proveedor externo. La integración con un proveedor real (p. ej., Stripe) corresponde a una implementación alternativa del mismo puerto y queda fuera del alcance del presente ciclo.

#### 5.2.2.7. Software Deployment Evidence for Sprint Review

Durante el Sprint 2, el equipo realizó el despliegue de la **Frontend Web Application** en Firebase Hosting y de la **API REST simulada (json-server)** en Render, dejando el flujo completo disponible en línea.

**1. Despliegue del frontend en Firebase Hosting**

Se utilizó el proyecto `triaid-solidevs` de Firebase, con el archivo `firebase.json` configurado para servir el build de producción de Vite (`dist/`) en modo Single Page Application:

```json
{
  "hosting": {
    "public": "dist",
    "rewrites": [{ "source": "**", "destination": "/index.html" }]
  },
  "database": {
    "rules": "database.rules.json"
  }
}
```

El build y despliegue se ejecutaron con:

```bash
npm run build
firebase deploy --only hosting,database
```

URL de la aplicación: 🔗 **[https://triaid-solidevs.web.app](https://triaid-solidevs.web.app)**

**2. Despliegue de la API simulada en Render**

Se creó el repositorio `triaid-api` con un servidor json-server 0.17.4 (puerto dinámico `process.env.PORT`) y se conectó a Render como Web Service (plan free, runtime Node):

```bash
git push origin main   # auto-deploy en Render
```

URL de la API: 🔗 **[https://triaid-api.onrender.com/api/v1](https://triaid-api.onrender.com/api/v1)**

La persistencia es en disco (lowdb escribe `db.json` en cada mutación) y, adicionalmente, cada escritura dispara un respaldo automático del estado al repositorio, de modo que los datos sobreviven a reinicios y re-despliegues.

**3. Conexión frontend ↔ API**

El frontend resuelve la URL del backend mediante variables de entorno, sin cambios en el código entre entornos:

```
# .env.production
VITE_TRIAGE_PLATFORM_API_URL=https://triaid-api.onrender.com/api/v1
VITE_CLASSIFICATIONS_ENDPOINT_PATH=/triage-classifications
VITE_REFERRALS_ENDPOINT_PATH=/referrals
VITE_SPECIALTIES_ENDPOINT_PATH=/specialties
VITE_PATIENTS_ENDPOINT_PATH=/patients
VITE_EPISODES_ENDPOINT_PATH=/episodes
VITE_DEVICES_ENDPOINT_PATH=/devices
VITE_SYMPTOMS_ENDPOINT_PATH=/symptoms
VITE_ALERTS_ENDPOINT_PATH=/alerts
```

#### 5.2.2.8. Team Collaboration Insights during Sprint

Para el desarrollo de este segundo sprint, todos los miembros del equipo desarrollaron y colaboraron de manera activa y continua. De tal modo, se muestra como evidencia los insights de cada miembro del equipo.

<p align="left">
  <img src="../assets/insights/team-insights-sprint2.png">
</p>


### 5.2.3. Sprint 3

El tercer sprint marcó el paso de la simulación a la plataforma real: el equipo construyó el backend de Tri-Aid como una solución .NET de siete bounded contexts con Entity Framework Core y MySQL, expuso los endpoints REST que la aplicación web consume, alineó ambos contratos (ADR-010), integró el flujo clínico de extremo a extremo y desplegó el stack productivo (Web Services en Render con base de datos gestionada MySQL en Aiven, y Web Application en Firebase Hosting).

#### 5.2.3.1. Sprint Planning 3.

En esta sección se especifican los aspectos principales del Sprint Planning Meeting. El tercer sprint es el de mayor impacto técnico del ciclo: reemplaza el backend simulado por servicios reales sin romper el contrato que la aplicación web ya consume, y culmina con el primer despliegue productivo del stack completo.

| Campo / Sección | Detalle |
| :--- | :--- |
| Sprint # | Sprint 3 |
| Date | 2026-10-09 |
| Time | 9:00 PM |
| Location | Google Meet |
| Prepared By | Huayta Fuentes, Hernan Gabriel |
| Attendees (to planning meeting) | Alva Ayala, Mitchell Adriano / Castro Solorza, Nicolás Eduardo / Huayta Fuentes, Hernan Gabriel / Ochoa Prado, Enrique Augusto |
| Sprint 3 Review Summary | Durante el Sprint 3 se implementó la solución backend de Tri-Aid con los bounded contexts IAM, Subscription, Patient Registration, Triage Classification, Alerting, Specialty Assignment y Devices, cada uno con su dominio, servicios de comando y consulta, persistencia EF Core y fachada REST. Se alineó el contrato con el cliente web (ADR-010): sesiones y registro anónimo de personal, identificadores de episodio como cadena, especialidad por nombre en las derivaciones y alertas servidas bajo /alerts con CRUD completo. Se reconectó la aplicación web al API real y se verificó el flujo clínico de extremo a extremo (registro, signos vitales, clasificación NT-158, generación de alertas, reconocimiento, escalamiento a Trauma Shock, derivación y comprobante). El Product Owner aprobó el despliegue productivo (Render + Aiven MySQL + Firebase Hosting) y recomendó reforzar la generación automática de alertas en el paso de confirmación. |
| Sprint 3 Retrospective Summary | El equipo identificó como acierto mantener el contrato del frontend como fuente de verdad durante el swap de backend, lo que evitó reescribir la capa de infraestructura del cliente. Como oportunidades de mejora se acordó: (1) registrar el webhook de despliegue automático al reconfigurar un servicio existente, ya que la reconversión del servicio de Render exigió disparos manuales; (2) versionar el backend con un tag por merge a develop y un changelog por versión, para que la evidencia del sprint sea trazable commit a commit. |
| Sprint 3 Goal | Nuestro enfoque está en que los hospitales y clínicas usen Tri-Aid como un servicio real disponible en internet: con cuentas para su personal, planes de suscripción y la información de cada paciente guardada de forma permanente.<br>Creemos que esto entrega al personal de triaje una herramienta confiable que conserva los datos de los pacientes y las alertas entre turnos, y a las instituciones la posibilidad de empezar a usar la plataforma.<br>Esto se confirmará cuando el personal de una institución inicie sesión en la aplicación publicada, atienda a un paciente de principio a fin (registro, signos vitales, clasificación, alertas y derivación con comprobante) y encuentre esa información disponible al volver a ingresar. |
| Sprint 3 Velocity | Para este Sprint 3, evaluando el desempeño de los dos sprints previos y el alcance técnico del backend, se ha establecido un Velocity de 68 Story Points. |
| Sum of Story Points | 68 |

#### 5.2.3.2. Aspect Leaders and Collaborators

En esta sección se presenta la matriz de liderazgo y colaboración (LACX), donde se definen los roles de cada integrante del equipo en los distintos aspectos considerados dentro del Sprint.

Los aspectos seleccionados corresponden a las principales áreas del proyecto Tri-Aid en este sprint: desarrollo de los Web Services (backend .NET), evolución de la Web Application, modelado y base de datos, documentación de servicios y despliegue.

| Team Member (Last Name, First Name) | GitHub Username | Web Services | Web Application | Database & Modeling | Services Documentation | Deployment |
|------------------------------------|----------------|--------------|-----------------|---------------------|------------------------|------------|
| Alva Ayala, Mitchell Adriano | Upcino | C | C | L | C | C |
| Castro Solorza, Nicolás Eduardo | NicoCSE | C (Alerting) | C | C | L | C |
| Huayta Fuentes, Hernan Gabriel | Homesman | L (IAM, Subscription, Triage Classification, Specialty Assignment, integración) | L | C | C | L |
| Ochoa Prado, Enrique Augusto | EnriqueO-18 | C (Devices, Patient Registration) | L | C | C | C |

#### 5.2.3.3. Sprint Backlog 3

El objetivo de este sprint backlog 3 fue asignar la construcción del backend por bounded context —un líder por contexto, igual que en la aplicación web—, la exposición de los endpoints REST que el cliente ya consume, la conexión del frontend al API real y el despliegue productivo del stack completo. Durante este Sprint, el equipo trabajó de manera colaborativa y en paralelo, integrando cada contexto a develop mediante merges revisados y versionando cada merge con un tag semántico (v0.1.0 a v0.11.0).

Las siguientes capturas muestran el tablero del equipo (Jira) con el sprint backlog 3 mapeado por User Story y tareas:

<div align="center">
  <img src="../assets/jira/fig-jira-sprint3.png">
</div>

URL del tablero: https://webwarriors-aquanetix-202610.atlassian.net/jira/software/projects/SOLID/boards/67/backlog

Las User Stories de la tabla usan los mismos identificadores del Product Backlog de la sección 3.3; las tareas técnicas de despliegue, versionado y documentación no dependen de una User Story en particular.

Cada historia se descompuso en tareas de ingeniería de 4 a 8 horas, vinculadas con los commits que las implementaron (sección 5.2.3.4). A continuación, se detallan las User Stories priorizadas y sus tareas:

| US Id | Title | Task Id | Task Title | Description | Estimation (Hours) | Assigned To | Status |
|------|------|--------|------------|------------|-------------------|-------------|--------|
| US-40 | Autenticación del personal | T-01 | Dominio IAM | Agregados User, Session y PatientSession, comandos y eventos de dominio | 6 | Hernan Huayta | Done |
| US-50 | Endpoint de generación de token | T-02 | Servicios de autenticación | Sign-in del personal y del paciente, hashing BCrypt y emisión de JWT | 6 | Hernan Huayta | Done |
| US-40 | Autenticación del personal | T-03 | API de IAM | Controladores auth, sessions y users; middleware de autorización por rol | 5 | Hernan Huayta | Done |
| US-51 | Contratación de plan institucional | T-04 | Dominio Subscription | Agregados Subscription, Institution y Plan; puerto IPaymentGateway | 5 | Hernan Huayta | Done |
| US-51 | Contratación de plan institucional | T-05 | Persistencia de suscripciones | Repositorios EF Core, SimulatedPaymentGateway y semilla de planes | 4 | Hernan Huayta | Done |
| US-52 | Renovación y estado de la suscripción | T-06 | API de suscripciones | Endpoints de instituciones, planes, suscripciones, renovación y auto-cargo | 5 | Hernan Huayta | Done |
| US-19 | Sugerencia de nivel de prioridad | T-07 | Motor NT-158 | NT158Engine y value objects ETriageLevel, EClassificationState y VitalSignsSummary | 6 | Hernan Huayta | Done |
| US-46 | Endpoint de cálculo de prioridad | T-08 | Agregado Classification | Comandos, eventos ClassificationConfirmed/Modified y repositorio | 5 | Hernan Huayta | Done |
| US-47 | Endpoint de confirmación de triaje | T-09 | API de clasificaciones | ClassificationsController: sugerir, confirmar, modificar y consultas por episodio | 5 | Hernan Huayta | Done |
| US-20 | Aprobación de prioridad sugerida | T-10 | Alineación con el cliente web | Estado Assigned y aprobación antes de confirmar la clasificación | 4 | Hernan Huayta | Done |
| US-49 | Endpoint de transmisión de incidentes | T-11 | Dominio Alerting | Agregado Alert con nivel, métrica y estado | 5 | Nicolás Castro | Done |
| US-49 | Endpoint de transmisión de incidentes | T-12 | Ciclo de vida de alertas | Comandos crear, reconocer, escalar y resolver; repositorio EF Core | 5 | Nicolás Castro | Done |
| US-49 | Endpoint de transmisión de incidentes | T-13 | API de alertas | AlertsController con recursos, assemblers y consulta de alertas activas | 5 | Nicolás Castro | Done |
| US-27 | Reconocimiento de incidente | T-14 | Centro de alertas web | Reconocimiento directo y escalamiento con confirmación a Trauma Shock | 5 | Nicolás Castro | Done |
| US-30 | Recomendación de especialidad | T-15 | Reglas de especialidad | SpecialtyRules (US30 a US33) y catálogo codificado de dieciséis síntomas | 5 | Hernan Huayta | Done |
| US-30 | Recomendación de especialidad | T-16 | Catálogo de especialidades | Semilla de especialidades y endpoint de síntomas | 4 | Hernan Huayta | Done |
| US-31 | Asignación a consultorio | T-17 | Dominio Specialty Assignment | Agregados Referral, Specialty y Voucher; comandos y eventos de dominio | 6 | Hernan Huayta | Done |
| US-31 | Asignación a consultorio | T-18 | Servicio de derivaciones | SpecialtyAssignmentService y repositorios EF Core | 5 | Hernan Huayta | Done |
| US-33 | Comprobante de derivación | T-19 | API de derivaciones | Endpoints de derivación, reasignación y comprobantes | 5 | Hernan Huayta | Done |
| US-44 | Endpoint de registro de paciente | T-20 | Dominio Patient Registration | Agregados Patient y TriageEpisode, comandos, value objects y eventos | 6 | Enrique Ochoa | Done |
| US-44 | Endpoint de registro de paciente | T-21 | Servicios de registro | Registro, perfil temporal, regularización de identidad y transiciones del episodio | 5 | Enrique Ochoa | Done |
| US-44 | Endpoint de registro de paciente | T-22 | API de pacientes y episodios | PatientsController y TriageEpisodesController con recursos y assemblers | 5 | Enrique Ochoa | Done |
| US-45 | Endpoint captura de signos vía IoT | T-23 | Dominio Devices | Agregados Device y VitalSignsReading; value object EDeviceType | 5 | Mitchell Adriano | Done |
| US-45 | Endpoint captura de signos vía IoT | T-24 | Persistencia de dispositivos | Repositorios y configuración EF Core; lectura de signos vitales desde dispositivos | 5 | Mitchell Adriano | Done |
| US-45 | Endpoint captura de signos vía IoT | T-25 | API de dispositivos | DevicesController y VitalSignsReadingsController alineados al record del cliente web | 4 | Enrique Ochoa | Done |
| US-40 | Autenticación del personal | T-26 | BC IAM en el cliente | User, iamStore, IamApi, login, cuentas del personal y perfil | 6 | Hernan Huayta | Done |
| US-53 | Acceso al portal según plan | T-27 | Acceso por institución | Suscripción por institución, guard de acceso, rol administrador y pantalla de suspensión | 5 | Hernan Huayta | Done |
| US-51 | Contratación de plan institucional | T-28 | Registro self-service | Wizard de tres pasos, catálogo de planes y BaseEndpoint por inquilino | 6 | Enrique Ochoa | Done |
| US-44 | Endpoint de registro de paciente | T-29 | Patient Registration sobre la API | Assemblers, gateways de paciente y episodio, sincronización de estados | 6 | Enrique Ochoa | Done |
| US-44 | Endpoint de registro de paciente | T-30 | Swap del backend (ADR-010) | API REST como única fuente de verdad y entornos dev/prod separados | 6 | Hernan Huayta | Done |
| US-44 | Endpoint de registro de paciente | T-31 | Correcciones de integración | Vitales persistidos en el episodio, clasificación vacía y alertas una sola vez | 4 | Enrique Ochoa | Done |
| — | Tarea técnica: despliegue de la solución | T-32 | Contenedor y servicio en Render | Dockerfile multi-etapa .NET 10, servicio en Render y MySQL gestionado en Aiven | 6 | Hernan Huayta | Done |
| — | Tarea técnica: despliegue de la solución | T-33 | Web application en Firebase | Hosting consumiendo el API desplegada y verificación E2E del stack público | 5 | Hernan Huayta | Done |
| — | Tarea técnica: integración y versionado del backend | T-34 | Integración de bounded contexts | Integración de los siete contextos en develop y resolución de conflictos de Program.cs y AppDbContext | 5 | Hernan Huayta | Done |
| — | Tarea técnica: integración y versionado del backend | T-35 | Release engineering | Gitflow por merge con tags anotados 0.1.0 a 1.0.0 y CHANGELOG del release | 4 | Hernan Huayta | Done |
| — | Tarea técnica: documentación de servicios | T-36 | Documentación del cliente web | CHANGELOG del frontend y Architecture Decision Records 001 a 010 | 5 | Enrique Ochoa | Done |
| — | Tarea técnica: documentación de servicios | T-37 | Documentación de la API | OpenAPI/Scalar por bounded context y tabla de servicios del sprint | 5 | Nicolás Castro | Done |
| US-04 | Planes de suscripción | T-38 | Landing hacia el producto | CTAs por rol y planes de prueba enlazados al registro de la app desplegada | 4 | Nicolás Castro y Enrique Ochoa | Done |
| — | Tarea técnica: evidencias del Sprint Review | T-39 | Evidencias del Sprint Review | Capturas de ejecución, despliegue y servicios del stack completo | 4 | Hernan Huayta | Done |

#### 5.2.3.4. Development Evidence for Sprint Review

En esta sección se presentan los commits que evidencian el trabajo realizado durante el Sprint 3, sobre los repositorios del Web Services (triaid-platform, versiones 0.1.0 a 1.0.0) y de la Web Application (triaid-webapp, versiones 2.1.0 a 3.0.0). Cada commit está vinculado al identificador de la tarea de ingeniería del Sprint Backlog 3 (sección 5.2.3.3) que implementó, de modo que la trazabilidad User Story → tarea → commit es directa. Los identificadores corresponden a los commits publicados en las ramas `develop` de ambos repositorios.

| Task Id | Repository | Branch | Commit Id | Commit Message | Committed on (Date) | Author |
|---------|-----------|--------|-----------|----------------|--------------------|--------|
| T-01 | triaid-platform | feature/iam | `540c1ac` | feat(iam): domain model with User aggregate, value object and domain events | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-platform | feature/iam | `a8a0971` | feat(iam): domain model with User and Session aggregates | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-platform | feature/iam | `bba7d7d` | feat(iam): repository contract and password hashing port | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | feature/iam | `832fe5e` | feat(iam): BCrypt hashing and EF Core repositories | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | feature/iam | `712cc68` | feat(iam): BCrypt hashing service | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | feature/iam | `ce14d89` | feat(iam): JWT TokenService and token settings | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | feature/iam | `320edfe` | feat(iam): auth and staff command services | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | feature/iam | `5715e62` | feat(iam): UserCommandService with auth and onboarding flows | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `2f4c616` | feat(iam): EF Core user repository with tenant-scoped queries | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `e7ac2bb` | feat(iam): request authorization middleware with Authorize attributes | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `65e0387` | feat(iam): UserQueryService and IamContextFacade ACL | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `3fcddbe` | feat(iam): REST resources, assemblers and controllers | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `14e6432` | feat(iam): REST facade with RBAC | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `803de8f` | feat(iam): wire JWT authentication and database context in the host | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `3d4b3c8` | feat(iam): expose plain password and anonymous staff registration | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam | `caf15a4` | refactor(iam): open staff endpoints to the web client contract | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-03 | triaid-platform | feature/iam-sessions | `423e046` | feat(iam): add session management endpoints for the web client | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-04 | triaid-platform | feature/iam | `d5c1c84` | feat(subscription): domain aggregates and payment gateway port | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-05 | triaid-platform | feature/integration | `f731cb0` | feat(shared): Result pattern, Error types and strongly-typed id converter | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-05 | triaid-platform | feature/integration | `1284f42` | feat(shared): wire triage classification and specialty assignment services and EF configuration | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-05 | triaid-platform | feature/integration | `909e995` | feat(subscription): authenticate subscription endpoints through the IAM middleware | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-06 | triaid-platform | feature/clinical-contract | `6db3792` | feat(subscription): REST facade compatible with the web client | 06/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-06 | triaid-platform | feature/clinical-contract | `30b74a9` | feat(subscription): open subscription endpoints to the web client contract | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-06 | triaid-platform | feature/clinical-contract | `1bf2056` | fix(subscription): accept web client checkout bodies with null identifiers | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-07 | triaid-platform | feature/triage-classification | `9c0ece0` | feat(triage-classification): add triage level, classification state and vital signs value objects | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-07 | triaid-platform | feature/triage-classification | `c5403fb` | feat(triage-classification): implement NT-158 engine with normative rule table (US19) | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-08 | triaid-platform | feature/triage-classification | `e4b8f95` | feat(triage-classification): add Classification aggregate with commands, queries and events | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-08 | triaid-platform | feature/triage-classification | `6d1b57d` | feat(triage-classification): add repository contract and application services | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-platform | feature/triage-classification | `65f57b5` | feat(triage-classification): add EF Core mapping and repository | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-platform | feature/triage-classification | `167adbd` | feat(triage-classification): expose REST facade under /triage-classifications | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | feature/clinical-contract | `022f7dd` | feat(triage-classification): align episode identifiers with the web client | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | feature/clinical-contract | `3cd0863` | fix(triage-classification): serve web client classification records | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | feature/clinical-contract | `6f0541d` | fix(triage-classification): make episode query optional for full listings | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | feature/clinical-contract | `38ab3a6` | fix(triage-classification): expose confirmed state under the client state key | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | feature/clinical-contract | `4c2c18e` | fix(triage-classification): preserve the client approval state between approve and confirm | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-11 | triaid-platform | feature/alerting | `61dba6c` | feat(alert): apply alerting configuration in AppDbContext | 06/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `8e1fec0` | refactor(alert): enhance documentation and add properties for clinical context in Alert aggregate | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `0bdb8ab` | feat(alert): add CreateAlertCommand for clinical alert creation | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `d14cd08` | feat(alert): add UpdateAlertCommand for modifying alert severity and escalation destination | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `058ddab` | feat(alert): add GetAlertByIdQuery for retrieving alert details by ID | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `0d4233d` | feat(alert): add ListAllAlertsQuery for retrieving all alerts | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `3c03e24` | feat(alert): add ListAsync and GetByIdAsync methods to IAlertRepository for alert retrieval | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `8d4e9af` | feat(alert): add ListAsync and GetByIdAsync methods for alert retrieval | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `281c3aa` | feat(alert): implement CreateAlertCommand and UpdateAlertCommand for alert state management | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `7ab749e` | feat(alert): add Handle methods for ListAllAlertsQuery and GetAlertByIdQuery in AlertQueryService | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `95533e9` | feat(alert): add Handle methods for ListAllAlertsQuery and GetAlertByIdQuery in AlertQueryService | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `6017816` | feat(alert): update AlertResource to enhance alert detail representation and include additional patient information | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `ca5b2e1` | feat(alert): enhance AlertResource mapping to include patient details and severity representation | 11/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-11 | triaid-platform | feature/alerting | `c42037c` | feat(alert): serve alerts under the alerts route with full crud | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-11 | triaid-platform | feature/alerting | `516eb80` | feat(alert): add web client alert resources and input assemblers | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-12 | triaid-platform | feature/alerting-corrections-plus | `0229db8` | fix(alerting): convert owned value objects to value conversions to fix EF key collision | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-12 | triaid-platform | feature/alerting-corrections-plus | `58df179` | fix(alerting): convert AlertMetric owned type to JSON column to fix key collision | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-12 | triaid-platform | feature/alerting-corrections-plus | `cfcd86b` | fix(alerting): register AlertRepository and query/command services in DI | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-13 | triaid-platform | feature/alerting-corrections-plus | `f5f6169` | fix(alert): remove redundant semicolon in Alert constructor | 06/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | feature/alerting-corrections-plus | `5d21f13` | fix(alert): evaluate active alert queries in memory to avoid translation errors | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-14 | triaid-webapp | release/v3.0.0 | `af726e0` | ux(alerting): acknowledge alerts directly without confirmation | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-platform | feature/specialty-assignment | `de3dd75` | feat(specialty-assignment): add Specialty catalog, Referral aggregate and clinical rules (US30-US33) | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-16 | triaid-platform | feature/clinical-contract | `995bc16` | feat(specialty-assignment): add voucher persistence and symptom catalog | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-17 | triaid-platform | feature/specialty-assignment | `de3dd75` | feat(specialty-assignment): add Specialty catalog, Referral aggregate and clinical rules (US30-US33) | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-18 | triaid-platform | feature/specialty-assignment | `5811884` | feat(specialty-assignment): add application service and EF persistence | 06/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-19 | triaid-platform | feature/clinical-contract | `8c0bc96` | feat(specialty-assignment): expose REST facade and fix alerting owned-type configuration | 06/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-19 | triaid-platform | feature/clinical-contract | `cb48f8f` | feat(specialty-assignment): expose referral records for the web client | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-20 | triaid-platform | feature/patient-registration | `1e21619` | chore(config): remove password placeholder from connection string | 02/11/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `103260b` | docs(patient): add summary documentation to services and repositories | 02/11/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `3624f99` | feat(patient): add PatientRegistrationError for result failures | 25/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `7280467` | feat(patient): add patient registration service contract | 25/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `e8cc5e1` | feat(patient): implement PatientRegistrationService use cases | 25/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `8b47408` | feat(patient): add patient REST resources | 26/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `bb04b28` | feat(patient): add patient resource and command assemblers | 26/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `52d3c7f` | feat(patient): add PatientsController with registration endpoints | 26/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `e6bc304` | feat(patient): register patient registration services and MySQL context | 26/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `a3c80ad` | docs(patient): add http requests for patient registration endpoints | 26/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `88864ac` | feat(episode): add EEpisodeState enumeration | 28/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `ec90dcc` | feat(episode): add OpenTriageEpisodeCommand | 28/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `99248b6` | feat(episode): add TriageEpisode aggregate with state transitions | 28/10/2026 | Ochoa Prado, Enrique Augusto |
| T-20 | triaid-platform | feature/patient-registration | `54cbd26` | feat(episode): add triage episode repository contract | 29/10/2026 | Ochoa Prado, Enrique Augusto |
| T-21 | triaid-platform | feature/clinical-contract | `0e050fc` | feat(patient-registration): serve episodes under the episodes route | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-21 | triaid-platform | feature/clinical-contract | `c1e5989` | feat(patient-registration): persist confirmed vitals on the episode record | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-21 | triaid-platform | feature/clinical-contract | `6730d99` | feat(episode): add triage episode service contract | 30/10/2026 | Ochoa Prado, Enrique Augusto |
| T-21 | triaid-platform | feature/clinical-contract | `5ebe30a` | feat(episode): implement TriageEpisodeService with open and state change use cases | 30/10/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `3f5b41a` | feat(episode): add triage episode resource assembler | 01/11/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `9e17224` | feat(episode): add TriageEpisodesController with lifecycle endpoints | 01/11/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `c70ffc2` | feat(episode): register triage episode services | 01/11/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `aa9eb53` | docs(episode): add http requests for triage episode endpoints | 01/11/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `9bdbee4` | feat(episode): implement TriageEpisodeRepository with patient lookups | 29/10/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `fb3495d` | feat(episode): map TriageEpisode to triage_episodes table with patient foreign key | 29/10/2026 | Ochoa Prado, Enrique Augusto |
| T-22 | triaid-platform | feature/patient-registration | `0165d28` | feat(episode): add triage episode REST resources | 30/10/2026 | Ochoa Prado, Enrique Augusto |
| T-23 | triaid-platform | feature/devices-management | `004e851` | feat(devices): add Device aggregate domain model | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-23 | triaid-platform | feature/devices-management | `f51675a` | feat(devices): add VitalSignsReading domain model and aggregate | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-24 | triaid-platform | feature/devices-management | `b9fea60` | chore(api): update project configuration and dependencies for devices bounded context | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `426182f` | feat(devices): add AppDbContext update configuration for devices entities | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `d0a3027` | feat(devices): add EDeviceType value object enum for medical devices | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `0e7c891` | feat(devices): add IDeviceRepository domain repository interface | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `c65e631` | feat(devices): add IVitalSignsReadingRepository domain repository interface | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `4519aa8` | feat(devices): add ModelBuilderExtensions utility for entity configurations | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `e1abd0c` | feat(devices): add DeviceConfiguration Entity Framework fluent configuration | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `00cdf60` | feat(devices): add VitalSignsReadingConfiguration Entity Framework fluent configuration | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `9f7bd57` | feat(devices): add DeviceRepository data access implementation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `cb61887` | feat(devices): add VitalSignsReadingRepository data access implementation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `472c800` | feat(devices): add DevicesController for device management | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `041202b` | feat(devices): add VitalSignsReadingsController for vital signs | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `460b706` | feat(devices): add CreateDeviceResource for device creation requests | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `92f27d2` | feat(devices): add CreateVitalSignsReadingResource vital signs creation requests | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `e9fa8f2` | feat(devices): add DeviceResource for device response representation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `b565edc` | feat(devices): add VitalSignsReadingResource for vital signs response representation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `99dd6d7` | feat(devices): add DeviceAssembler mapping helper for device data transformation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `1cb2739` | feat(devices): add VitalSignsReadingAssembler mapping helper for vital signs transformation | 08/11/2026 | Alva Ayala, Mitchell Adriano |
| T-25 | triaid-platform | feature/devices-management | `a2fda95` | fix(devices): restore devices and vital signs repositories in DI | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | feature/devices-management | `8915463` | feat(devices): add heart rate monitor device type | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `7b12878` | refactor(devices): make the device serial number optional | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `b0b0e14` | fix(devices): stamp the registration date when a device is created | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `ce2d0bb` | feat(devices): add online state to the device aggregate | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `fad32b2` | feat(devices): map the online state of devices | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `dd7758a` | feat(devices): track the last use of each device | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `8d0a6b0` | feat(devices): map the last use of devices | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `9d72941` | feat(devices): link devices to a triage episode | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `9826e46` | feat(devices): map the episode link of devices | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `84d0a2e` | feat(devices): tag devices with their institution | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `09d6fff` | feat(devices): map the institution of devices | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `3339448` | feat(devices): add create device command | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `f78952e` | feat(devices): register devices from the create device command | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `57f9a42` | feat(devices): add update device command | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `9cea694` | feat(devices): replace the device record from the update device command | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `5d897e0` | refactor(devices): move device resource mapping to a resource from entity assembler | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `539b149` | feat(devices): map device types to the frontend type keys | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `aa98133` | feat(devices): convert the last use between the frontend time and the stored date | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `4bdc1f2` | feat(devices): align the device resource with the frontend device record | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `f8c2e3f` | feat(devices): accept the frontend device record on create | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `680567c` | feat(devices): add update device resource | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `99d35ff` | feat(devices): add update device command from resource assembler | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `676ddfe` | feat(devices): add endpoint to update the full device record | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `deda7f5` | feat(devices): add endpoint to remove a device from the inventory | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | feature/devices-management | `a1b7633` | docs(devices): document parameters and responses of the device endpoints | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-26 | triaid-webapp | feature/iam-bc | `29594c0` | feat(iam): institution registration with duplicate username validation | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `108c2ed` | feat(iam): integrate registration flow into app shell, routing and i18n | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `3e48022` | feat(iam): redesign register view with the standard auth shell layout | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `359c013` | fix(iam): position password eye toggles inside register inputs | 03/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `17d7d06` | fix(iam): position password eye toggles inside wizard inputs | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `ae8e1c5` | feat(iam): early institution availability check on register step 1 | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `a64c589` | fix(iam): reserve validation space in register fields | 06/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-webapp | feature/iam-bc | `cf731e4` | fix(iam): show contact-admin notice instead of payment link for non-admin staff | 28/10/2026 | Huayta Fuentes, Hernan Gabriel |
| T-27 | triaid-webapp | feature/iam-bc | `c3bc762` | feat(subscription): add trial status with 14-day window to the subscription entity | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-27 | triaid-webapp | feature/iam-bc | `3ae6657` | feat(subscription): add startTrial onboarding and institution-scoped subscription lookup | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-27 | triaid-webapp | feature/iam-bc | `7c894db` | feat(subscription): enforce plan staff-account limits with seat usage indicators | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-27 | triaid-webapp | feature/iam-bc | `72aca37` | fix(subscription): resolve selected plan slug in trial onboarding | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `fe4b503` | feat(iam): public institution register view with plan preselection | 02/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `9b5d1f5` | feat(subscription): card-required trial with 3-step register wizard and auto-charge | 04/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `ef1db58` | feat(subscription): plan cards with full benefits in register wizard, align seed catalog with landing | 05/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `4cda783` | style(iam): align register plan cards with the landing pricing section | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `f82e6c6` | style(iam): refine wizard layout, price sizing and validation spacing | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `1d21a48` | feat(i18n): localize plan catalog with raw-data fallback | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `21b6104` | fix(i18n): restore summary keys used by payment step and missing welcome toast | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `2218d05` | fix(iam): numeric-only card input with blur formatting and toast field names | 09/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `453eac3` | feat(shared): tenant-scoped base endpoint isolates clinical data per institution | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `ab948e5` | fix(iam): merge profile edits over stored record to preserve institution, role and shift | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `87255d3` | fix(i18n): add missing plan.institutional.price label | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `35e235f` | feat(iam): reorder register wizard to plan first, then account, then card | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | feature/iam-bc | `0deee52` | feat(i18n): add patient registration save error message | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `8fbd095` | feat(patient-registration): temporary portal credentials on patient creation and collision-safe episode ids | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | feature/patient-registration-backend | `193778c` | feat(patient-registration): add patient resources mirroring the api records | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `06b02e9` | feat(patient-registration): add triage episode resources and episode states | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `92a6ab4` | feat(patient-registration): add patient assembler for the store record | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `51b12ba` | feat(patient-registration): add triage episode assembler with utc arrival time | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `9929991` | feat(patient-registration): add temporary profile and contact endpoints to the api gateway | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `f77b12a` | feat(patient-registration): add open, start-triage and referred episode endpoints | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `cb5ae21` | fix(patient-registration): stop tenant filtering of patients and episodes from the api | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `68bdb02` | feat(patient-registration): load patients and triage episodes from the api | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `a6eba8f` | feat(patient-registration): register patients and open triage episodes through the api | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `d7d12b2` | feat(patient-registration): sync episode state with start-triage and referred endpoints | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `0326c22` | refactor(patient-registration): remove json-server update methods from the api gateway | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `af44a79` | fix(patient-registration): wait for the registration before opening the patient file | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `1a6fd08` | feat(patient-registration): show api validation errors when registration fails | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | feature/patient-registration-backend | `e43df0b` | fix(patient-registration): load persisted vitals from the episode record | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | feature/patient-registration-backend | `135717a` | fix(patient-registration): keep the vitals payload in the episode resource | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-30 | triaid-webapp | release/v3.0.0 | `4fef8e8` | style: english-only comments, remove inline body comments across all modules | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-30 | triaid-webapp | release/v3.0.0 | `87fb89e` | chore(env): point development api url to the platform backend | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-30 | triaid-webapp | release/v3.0.0 | `4003f1c` | fix(rest): apply rtdb response normalization only against rtdb | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-webapp | release/v3.0.0 | `1603f1b` | fix(triage-classification): treat missing classification as empty instead of failing | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-webapp | release/v3.0.0 | `af726e0` | ux(alerting): acknowledge alerts directly without confirmation | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | release/v1.0.0 | `04f787e` | chore(deployment): add docker image configuration for cloud hosting | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | release/v1.0.0 | `a338f16` | fix(api): expose the openapi and scalar documentation in every environment | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | release/v1.0.0 | `992bd92` | chore(persistence): switch the ef core provider from mysql to postgresql for the cloud deployment | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | release/v1.0.0 | `4722db0` | chore(persistence): restore the mysql provider with the aiven managed cloud database | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-33 | triaid-webapp | release/v3.0.0 | `b33acc5` | chore(deployment): point the production environment to the deployed triaid platform api | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-34 | triaid-platform | feature/integration | `f38980b` | build: update project version to 0.1.0 | 04/11/2026 | Ochoa Prado, Enrique Augusto |
| T-34 | triaid-platform | feature/integration | `721de51` | docs: add CHANGELOG.md for control version first release | 04/11/2026 | Ochoa Prado, Enrique Augusto |
| T-34 | triaid-platform | feature/integration | `4235512` | chore(project): update version to 0.2.0 in project file | 06/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-34 | triaid-platform | feature/integration | `7172df0` | docs: update changelog for version 0.2.0 release | 06/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-34 | triaid-platform | feature/integration | `852a3fe` | feat(shared): consolidated migration and merged-tree fixes | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-34 | triaid-platform | feature/integration | `c11206c` | merge: resolve Program.cs and AppDbContext conflicts for triage classification | 10/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `43fc1d3` | fix(api): ensure database schema is created before seeding on startup | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `e0ec61d` | feat(api): apply global api/v1 route prefix with camelCase enums | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `29c1ece` | fix(rest): accept null identifiers on web client save flows | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `12e9097` | fix(api): apply the named CORS policy to the request pipeline | 11/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `5aba1e4` | chore(release): prepare version 1.0.0 | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-35 | triaid-platform | release/v1.0.0 | `d2cb189` | docs(changelog): document the merge-based release history | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-36 | triaid-webapp | develop | `5dc3a53` | docs(readme): replace template readme with overview, goals and tech stack | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-36 | triaid-webapp | develop | `8e67761` | docs(readme): add ddd project structure and bounded context summaries | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-36 | triaid-webapp | develop | `0e34124` | docs(readme): add layer responsibilities, setup steps and environment variables | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-36 | triaid-webapp | develop | `4606405` | docs(readme): add routing, deployment, documentation and practices sections | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `40172de` | docs(changelog): add changelog with release 1.0.0 | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `eb80435` | docs(changelog): document unreleased iam and subscription changes | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `fc8dbe6` | docs(adrs): add adr-001 on ddd layered architecture with bounded contexts | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `9a7b380` | docs(adrs): add adr-002 on vue 3 and vite as core framework | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `ec24bf6` | docs(adrs): add adr-003 on reactive stores for state management | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `d6111b5` | docs(adrs): add adr-004 on primevue, design tokens and gsap for the ui layer | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `a926d29` | docs(adrs): add adr-005 on centralized http client with tenant scoping | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `c81fe4b` | docs(adrs): add adr-006 on assembler and resource pattern | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `00d3f7d` | docs(adrs): add adr-007 on route protection by session, role and subscription | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `3d3740b` | docs(adrs): add adr-008 on internationalization with vue i18n | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `a997229` | docs(adrs): add adr-009 on domain services, shared kernel and domain events | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-37 | triaid-webapp | feature/documentation | `c57c658` | docs(adrs): add adr-010 on fake backend and firebase environments | 11/11/2026 | Ochoa Prado, Enrique Augusto |
| T-39 | triaid-webapp | release/v3.0.0 | `37b3fd2` | docs(changelog): document the release history from the first landing era to the full-stack integration | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-39 | triaid-webapp | release/v3.0.0 | `b408a07` | chore(release): prepare version 3.0.0 | 12/11/2026 | Huayta Fuentes, Hernan Gabriel |

#### 5.2.3.5. Execution Evidence for Sprint Review

Las siguientes capturas muestran los endpoints de cada bounded context validados y desplegados en los Web Services productivos (Render), documentados con la interfaz interactiva Scalar.

**Figura 1. Endpoints del Bounded Context IAM (autenticación, personal y sesiones)**
<div align="center">
  <img src="../assets/scalar/scalar-iam.png">
</div>

**Figura 2. Endpoints del Bounded Context Subscription (planes, suscripciones e instituciones)**
<div align="center">
  <img src="../assets/scalar/scalar-subscription.png">
</div>

**Figura 3. Endpoints del Bounded Context Patient Registration (pacientes y episodios)**
<div align="center">
  <img src="../assets/scalar/scalar-patient.png">
</div>

**Figura 4. Endpoints del Bounded Context Triage Classification (motor NT-158)**
<div align="center">
  <img src="../assets/scalar/scalar-triage.png">
</div>

**Figura 5. Endpoints del Bounded Context Alerting (generación, reconocimiento y escalamiento)**
<div align="center">
  <img src="../assets/scalar/scalar-alerting.png">
</div>

**Figura 6. Endpoints del Bounded Context Specialty Assignment (síntomas, derivaciones y vouchers)**
<div align="center">
  <img src="../assets/scalar/scalar-specialty.png">
</div>

**Figura 7. Endpoints del Bounded Context Devices (inventario y lecturas de signos vitales)**
<div align="center">
  <img src="../assets/scalar/scalar-devices.png">
</div>

Adicionalmente, se presentan evidencias de la aplicación web en producción operando contra los Web Services reales, correspondientes al flujo clínico completo verificado de extremo a extremo: autenticación del personal, registro de paciente con episodio, clasificación NT-158 confirmada, generación automática de alertas, reconocimiento directo y escalamiento a Trauma Shock.

**Figura 8. Autenticación del personal contra el API desplegada**
<div align="center">
  <img src="../assets/exec/exec-login.png">
</div>

**Figura 9. Registro de paciente de emergencia con identidad temporal**
<div align="center">
  <img src="../assets/exec/exec-registration.png">
</div>

**Figura 10. Clasificación NT-158 confirmada con niveles críticos**
<div align="center">
  <img src="../assets/exec/fig-exec-classification.png">
</div>

**Figura 11. Centro de alertas con las alertas generadas al confirmar la clasificación**
<div align="center">
  <img src="../assets/exec/fig-exec-alert-center.png">
</div>

**Figura 12. Reconocimiento directo de una alerta (PUT /api/v1/alerts)**
<div align="center">
  <img src="../assets/exec/fig-exec-acknowledge.png">
</div>

**Figura 13. Escalamiento a Trauma Shock con confirmación (derivación inmediata TS-1)**
<div align="center">
  <img src="../assets/exec/fig-exec-escalate.png">
</div>

**Figura 14. Gestión del plan de suscripción de la institución**
<div align="center">
  <img src="../assets/exec/exec-subscription.png">
</div>

**Figura 15. Landing Page publicada con los call-to-action hacia la aplicación desplegada**
<div align="center">
  <img src="../assets/exec/exec-landing.png">
</div>

#### 5.2.3.6. Services Documentation Evidence for Sprint Review

Durante el Sprint 3 el equipo consolidó la documentación de los Web Services con OpenAPI y la interfaz interactiva **Scalar**, generada desde los controladores del API. A diferencia de Swagger UI, Scalar provee una experiencia de documentación moderna con cliente de pruebas integrado. La documentación se encuentra desplegada y accesible públicamente:

- **Scalar UI (documentación interactiva):** https://triaid-api.onrender.com/scalar/v1
- **Especificación OpenAPI (JSON):** https://triaid-api.onrender.com/openapi/v1.json

**Figura 16. Interfaz Scalar desplegada con los bounded context agrupados por controlador**
<div align="center">
  <img src="../assets/scalar/scalar-overview.png">
</div>

A continuación se presenta la relación de endpoints documentados con OpenAPI durante este Sprint, indicando para cada acción el verbo HTTP, la sintaxis de llamada, los parámetros esperados y la respuesta correspondiente.

| Bounded Context | Acción | Verbo HTTP | Sintaxis de llamada | Parámetros | Ejemplo de Request | Response |
|---|---|---|---|---|---|---|
| IAM | Iniciar sesión | POST | `/api/v1/auth/login` | Body `{username, password}` | `{"username":"admin","password":"triaid123"}` | `200 OK` · usuario + token JWT |
| IAM | Listar personal | GET | `/api/v1/users` | — | `GET /api/v1/users` | `200 OK` · `UserResource[]` |
| IAM | Registrar personal | POST | `/api/v1/users` | Body `UserResource` | `{"username":"lucia","password":"triaid123","role":"Nurse","institution":"Hospital Central de Lima"}` | `201 Created` |
| IAM | Abrir sesión de turno | POST | `/api/v1/sessions` | Body `SessionResource` | `{"staffId":1,"shift":"Morning"}` | `201 Created` |
| IAM | Cerrar sesión | DELETE | `/api/v1/sessions/{id}` | `id` (path) | `DELETE /api/v1/sessions/1` | `200 OK` |
| Subscription | Listar planes | GET | `/api/v1/plans` | — | `GET /api/v1/plans` | `200 OK` · `PlanResource[]` |
| Subscription | Crear suscripción | POST | `/api/v1/subscriptions` | Body `SubscriptionResource` | `{"institution":"Clínica San Isidro","planId":"plan-esencial","card":{"number":"4111111111111111"}}` | `201 Created` |
| Subscription | Actualizar suscripción | PUT | `/api/v1/subscriptions/{id}` | `id` (path) + Body | `PUT /api/v1/subscriptions/1` | `200 OK` |
| Patient Registration | Listar pacientes | GET | `/api/v1/patients` | — | `GET /api/v1/patients` | `200 OK` · `PatientResource[]` |
| Patient Registration | Registrar paciente y episodio | POST | `/api/v1/patients` | Body `PatientResource` | `{"dni":"17854296","names":"Rogelio","surnames":"Paredes Salas","birthDate":"1965-11-02","sex":"M"}` | `201 Created` · episodio abierto |
| Patient Registration | Listar episodios | GET | `/api/v1/episodes` | `?patientId` (query, opcional) | `GET /api/v1/episodes?patientId=1` | `200 OK` · `EpisodeResource[]` |
| Patient Registration | Confirmar signos vitales | PUT | `/api/v1/episodes/{id}` | `id` (path, string) + Body con `vitals` | `PUT /api/v1/episodes/2` con `vitals[{type,value}]` | `200 OK` |
| Triage Classification | Crear clasificación | POST | `/api/v1/triage-classifications` | Body `SuggestClassificationResource` | `{"episodeId":"2","vitals":[...]}` | `201 Created` · nivel NT-158 sugerido |
| Triage Classification | Clasificaciones por episodio | GET | `/api/v1/triage-classifications?episodeId={id}` | `episodeId` (query) | `GET /api/v1/triage-classifications?episodeId=2` | `200 OK` / `404` tolerado |
| Triage Classification | Transición de estado | PUT | `/api/v1/triage-classifications/{id}` | `id` (path) + Body `ModifyClassificationResource` | `PUT /api/v1/triage-classifications/2` con `state` | `200 OK` · estado eco del cliente |
| Alerting | Listar alertas | GET | `/api/v1/alerts` | — | `GET /api/v1/alerts` | `200 OK` · `AlertResource[]` |
| Alerting | Generar alerta | POST | `/api/v1/alerts` | Body `CreateAlertResource` (episode string) | `{"episode":"2","patientName":"...","vitalSign":"SpO2","value":"88 %","severity":"critical"}` | `201 Created` |
| Alerting | Reconocer / escalar | PUT | `/api/v1/alerts/{id}` | `id` (path) + Body `UpdateAlertResource` | `{"severity":"resolved"}` o `{"severity":"escalated","escalatedTo":"Trauma Shock"}` | `200 OK` · severidad actualizada |
| Specialty Assignment | Catálogo de síntomas | GET | `/api/v1/symptoms` | — | `GET /api/v1/symptoms` | `200 OK` · 16 síntomas ES/EN |
| Specialty Assignment | Derivar paciente | POST | `/api/v1/specialty-assignment/referrals` | Body con especialidad por nombre, síntoma e institución | `{"specialtyRef":{"key":"TraumaShock"},"symptom":"EMERGENCIA — SpO2 88 %","institution":"Hospital Central de Lima"}` | `201 Created` |
| Specialty Assignment | Emitir comprobante | POST | `/api/v1/vouchers` | Body `VoucherResource` | `POST /api/v1/vouchers` | `201 Created` · QR |
| Devices | Inventario de dispositivos | GET | `/api/v1/devices` | — | `GET /api/v1/devices` | `200 OK` · `DeviceResource[]` |
| Devices | Registrar dispositivo | POST | `/api/v1/devices` | Body `CreateDeviceResource` (record del frontend) | `{"type":"bp-monitor","name":"Monitor PA-01","institution":"Hospital Central de Lima"}` | `201 Created` |
| Devices | Actualizar / retirar | PUT / DELETE | `/api/v1/devices/{id}` | `id` (path) + Body | `PUT /api/v1/devices/1` / `DELETE /api/v1/devices/1` | `200 OK` / `200 OK` |

#### 5.2.3.7. Software Deployment Evidence for Sprint Review

Durante este Sprint se desplegó el stack productivo completo de la plataforma:

- **Web Services (.NET 10 en contenedor Docker):** desplegados en Render en https://triaid-api.onrender.com, con esquema y semillas creados automáticamente al arranque. El servicio reconvertido conserva la URL del release anterior del equipo (triaid-api), de modo que los integrantes ya la tenían registrada.
- **Base de datos MySQL gestionada:** Aiven (plan developer-1), accesible por TLS; el proveedor de EF Core abstrae el motor entre el desarrollo local (MySQL en Docker) y el despliegue.
- **Web Application (Vue 3):** desplegada en Firebase Hosting en https://triaid-solidevs.web.app, con el ambiente de producción apuntando a la API desplegada (ADR-010).
- **Landing Page:** publicada en GitHub Pages con los call-to-action enlazando a la aplicación.

**Figura 17. Base de datos MySQL desplegada en la nube mediante Aiven**
<div align="center">
  <img src="../assets/endpoints/db_cloud.png">
</div>

**Figura 18. Web Services desplegados en Render (contenedor Docker .NET 10)**
<div align="center">
  <img src="../assets/endpoints/render_backend.png">
</div>
**Figura 19. Interfaz Scalar desplegada públicamente en los Web Services**
<div align="center">
  <img src="../assets/fig-scalar-public.png">
</div>

**Figura 20. Panel de la aplicación en producción autenticado contra los Web Services (MySQL en Aiven)**
<div align="center">
  <img src="../assets/fig-deploy-panel-production.png">
</div>

#### 5.2.3.8. Team Collaboration Insights during Sprint

Para el desarrollo de este tercer sprint todos los miembros del equipo desarrollaron y colaboraron de manera activa y continua. La evidencia siguiente corresponde a los insights de GitHub de la ventana del sprint en el repositorio de Web Services (triaid-platform):

<div align="center">
  <img src="../assets/insights/fig-github-insights-av2.png">
</div>

Durante esta ventana, los cuatro integrantes registraron commits en el repositorio de Web Services: Nicolás Castro lideró el bounded context Alerting, Enrique Ochoa y Mitchell Adriano lideraron Devices y Vital Signs, y Hernan Huayta lideró IAM, Subscription, Triage Classification y Specialty Assignment, además del rol de integrador (merges, versionado semántico por merge y despliegue). En el Web Application, la reconexión al API real correspondió a Enrique Ochoa (Patient Registration) y Hernan Huayta (centro de alertas, contratos y despliegue).

La siguiente tabla resume los commits (sin contar merges) registrados en la rama develop de cada repositorio entre el 9 de octubre y el 13 de noviembre de 2026, periodo que abarca desde el Sprint Planning 3 hasta la entrega del AV2:

| Repositorio | Integrante (usuario de GitHub) | Commits |
| :--- | :--- | :---: |
| triaid-platform (Web Services) | Huayta Fuentes, Hernan Gabriel (Homesman) | 62 |
| triaid-platform (Web Services) | Ochoa Prado, Enrique Augusto (EnriqueO-18) | 61 |
| triaid-platform (Web Services) | Castro Solorza, Nicolás Eduardo (NicoCSE) | 35 |
| triaid-platform (Web Services) | Alva Ayala, Mitchell Adriano (adn0307) | 20 |
| SoliDevs-WebApplication_Tri-aid (Web Application) | Huayta Fuentes, Hernan Gabriel (Homesman) | 60 |
| SoliDevs-WebApplication_Tri-aid (Web Application) | Ochoa Prado, Enrique Augusto (EnriqueO-18) | 30 |
| landing-page (Landing Page) | Huayta Fuentes, Hernan Gabriel (Homesman) | 12 |
| landing-page (Landing Page) | Castro Solorza, Nicolás Eduardo (NicoCSE) | 1 |

En el mismo periodo, el repositorio de Web Services registró 16 merges, el de la Web Application 5 y el de la Landing Page 5, integrando el trabajo desde ramas feature y release según GitFlow.

La siguiente captura corresponde a los insights de GitHub del repositorio de la Web Application, con las contribuciones de los cuatro integrantes a la rama main a lo largo del proyecto:

<div align="center">
  <img src="../assets/insights/fig-github-insights-webapp-sprint3.png">
</div>

La siguiente captura corresponde a los insights de GitHub del repositorio de la Landing Page, con las contribuciones a la rama main a lo largo del proyecto:

<div align="center">
  <img src="../assets/insights/fig-github-insights-landing-sprint3.png">
</div>

### 5.2.4. Sprint 4

#### 5.2.4.1. Sprint Planning 4.

En esta sección se especifican los aspectos principales del Sprint Planning Meeting. El cuarto sprint convierte la plataforma integrada del Sprint 3 en un producto completo para varias instituciones: el paciente sigue su atención desde el **Portal del Paciente**, el comprobante de derivación viaja como **QR sellado** (impreso, en el portal o por correo), las alertas se consolidan como **incidentes clínicos** auditables y cada institución solo ve sus propios datos.

| Campo / Sección | Detalle |
| :--- | :--- |
| Sprint # | Sprint 4 |
| Date | 2026-11-21 |
| Time | 9:00 PM |
| Location | Google Meet |
| Prepared By | Huayta Fuentes, Hernan Gabriel |
| Attendees (to planning meeting) | Alva Ayala, Mitchell Adriano / Castro Solorza, Nicolás Eduardo / Huayta Fuentes, Hernan Gabriel / Ochoa Prado, Enrique Augusto |
| Sprint 4 Review Summary | Durante el Sprint 4 se entregó el Portal del Paciente full-stack (inicio de sesión con código de acceso, estado, turno en vivo y comprobante), el comprobante de derivación con token sellado AES-GCM, escáner de QR en admisión y envío por correo electrónico, la refactorización de Alerting al bounded context Incidents con reconocimiento, escalamiento a Trauma Shock y auditoría, el aislamiento de datos por institución con identidad única por institución, la internacionalización de la API (Accept-Language) y de la interfaz (catálogos anidados), la documentación OpenAPI de las 74 operaciones, el README y la licencia, y los releases 4.0.0 (web) y 2.0.0 (API) publicados en main. |
| Sprint 4 Retrospective Summary | El equipo identificó como acierto definir los puertos entre bounded contexts (IClassificationLookup, IAdmissionLookup, ITriageLookup, IReferralCloser) antes de integrar el portal, lo que evitó que un contexto tocara el modelo de otro. Como oportunidades de mejora se acordó: (1) verificar el remitente de Resend con un dominio propio antes de la entrega final, dado que el remitente de prueba solo entrega a la cuenta del proveedor; (2) mantener el tablero de Jira actualizado con la misma descomposición que el reporte; (3) reservar tiempo para revisar la documentación de endpoints en cada versión. |
| Sprint 4 Goal | Nuestro enfoque es que el paciente y el personal operen sobre una plataforma multi-institución lista para presentación: el paciente consulta su estado, turno y comprobante desde el portal; el personal escanea y envía comprobantes sellados, gestiona incidentes clínicos con escalamiento y auditoría, y cada institución trabaja solo con sus datos en su idioma.<br>Creemos que esto completa el flujo clínico del producto y deja la plataforma en un estado de release estable (4.0.0 / 2.0.0). |
| Sprint 4 Velocity | Para este Sprint 4, considerando la velocidad de los sprints previos y el alcance de integración del portal, el aislamiento multi-institución y la refactorización de incidentes, se ha establecido un Velocity de 59 Story Points. |
| Sum of Story Points | 59 |

Historias del Sprint 4 y su estimación:

| US Id | Título | Story Points | Tasks |
|---|---|---|---|
| US-35 | Acceso seguro al portal | 5 | T-01, T-02, T-03 |
| US-36 | Visualización en solo lectura | 5 | T-04, T-05, T-34 |
| US-37 | Posición en cola de espera | 3 | T-07 |
| US-38 | Explicación de prioridad asignada | 3 | T-06 |
| US-33 | Comprobante de derivación | 8 | T-08, T-09, T-10, T-11, T-12 |
| US-27 | Reconocimiento de incidente | 5 | T-13, T-14, T-15 |
| US-28 | Escalamiento de paciente crítico | 5 | T-16, T-17 |
| US-29 | Auditoría de incidentes emitidos | 3 | T-18, T-19 |
| US-10 | Consulta de historial de visitas | 3 | T-20 |
| US-40 | Autenticación del personal | 5 | T-21, T-22 |
| US-51 | Contratación de plan institucional | 3 | T-23 |
| US-53 | Acceso al portal según plan | 3 | T-24 |
| US-54 | Registro de la institución contratante | 3 | T-23 |
| US-55 | Vinculación de usuarios a la institución | 5 | T-25, T-26 |
| — | Tarea técnica: internacionalización y pulido de la interfaz | — | T-27, T-28, T-29 |
| — | Tarea técnica: despliegue, documentación y release | — | T-30, T-31, T-32, T-33 |
| **Total** | | **59** | **34 tasks · 178 h** |

#### 5.2.4.2. Aspect Leaders and Collaborators

En esta sección se presenta la matriz de liderazgo y colaboración (LACX), donde se definen los roles de cada integrante del equipo en los distintos aspectos considerados dentro del Sprint.

Los aspectos seleccionados corresponden a las áreas trabajadas en este sprint: Portal del Paciente y comprobantes, incidentes clínicos, multi-institución y suscripciones, internacionalización, y documentación y despliegue.

| Team Member (Last Name, First Name) | GitHub Username | Patient Portal & Vouchers | Clinical Incidents | Multi-institution & Subscriptions | Internationalization | Documentation & Deployment |
|------------------------------------|----------------|---------------------------|--------------------|-----------------------------------|----------------------|-----------------------------|
| Alva Ayala, Mitchell Adriano | Upcino | C | C | C | C | C |
| Castro Solorza, Nicolás Eduardo | NicoCSE | C | L | C | L | C |
| Huayta Fuentes, Hernan Gabriel | Homesman | L | C | L | C | L |
| Ochoa Prado, Enrique Augusto | EnriqueO-18 | L | C | C | C | C |

#### 5.2.4.3. Sprint Backlog 4

Cada historia del Sprint 4 se descompuso en tareas de ingeniería de 4 a 8 horas, y cada tarea está vinculada a los commits que la implementaron (sección 5.2.4.4).

Las siguientes capturas muestran el tablero del equipo (Jira) con el sprint backlog 4 mapeado por User Story y tareas de ingeniería, cada una estimada entre 4 y 8 horas:

<div align="center">
  <img src="../assets/jira/fig-jira-sprint4.png">
</div>

A continuación, se detallan las User Stories priorizadas, las tareas de ingeniería en que se descompuso cada una, su estimación, responsable y estado al cierre del sprint:

| US Id | Title | Task Id | Task Title | Description | Estimation (Hours) | Assigned To | Status |
|-------|-------|--------|------------|-------------|---------------------|-------------|--------|
| US-35 | Acceso seguro al portal | T-01 | Acceso seguro al portal | BC Patient Portal en el cliente: layout por pestañas, inicio de sesión, rutas, estilos y i18n | 6 | Ochoa Prado, Enrique Augusto | Done |
| US-35 | Acceso seguro al portal | T-02 | Autenticación del paciente en IAM | PatientSignInService, PatientSession, PatientAuthenticationController y puerto IPatientDirectory implementado por Patient Registration | 6 | Ochoa Prado, Enrique Augusto | Done |
| US-35 | Acceso seguro al portal | T-03 | Código de acceso al portal | EnablePortal con hash BCrypt, rotación del código y devolución única en el registro | 5 | Ochoa Prado, Enrique Augusto | Done |
| US-36 | Visualización en solo lectura | T-04 | Modelo de lectura del portal | PortalOverviewService con los puertos IClassificationLookup e IReferralLookup y endpoints /portal/overview y /portal/queue | 6 | Ochoa Prado, Enrique Augusto | Done |
| US-36 | Visualización en solo lectura | T-05 | Vistas Mi estado y Mi turno | Estado del episodio, nivel, signos y derivación; turno en vivo con actualización cada 45 s y diseño móvil | 6 | Ochoa Prado, Enrique Augusto | Done |
| US-36 | Visualización en solo lectura | T-34 | Línea de cuidado hasta la derivación | La línea temporal del portal termina en la espera de consulta: la derivación es la etapa actual y el historial de visitas la reporta como resultado; el diálogo de registro muestra solo el código de acceso y el comprobante conserva el único QR del flujo | 4 | Huayta Fuentes, Hernan Gabriel | Done |
| US-38 | Explicación de prioridad asignada | T-06 | Explicación de la prioridad asignada | Significado del nivel NT-158 en lenguaje simple, en español e inglés, dentro del portal | 4 | Ochoa Prado, Enrique Augusto | Done |
| US-37 | Posición en cola de espera | T-07 | Indicaciones de espera | Recomendaciones por estado del episodio en la pantalla de turno | 4 | Ochoa Prado, Enrique Augusto | Done |
| US-33 | Comprobante de derivación | T-08 | Comprobante sellado | VoucherCodeCipher (AES-256-GCM, clave PBKDF2) y endpoint POST /vouchers/referral/{id}/issue | 6 | Huayta Fuentes, Hernan Gabriel | Done |
| US-33 | Comprobante de derivación | T-09 | QR en el comprobante | Representación del token sellado como QR en el comprobante del personal, del portal y descargable | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-33 | Comprobante de derivación | T-10 | Escáner de QR en admisión | Lectura con cámara (html5-qrcode) y desde imagen (jsQR); verificación por GET /vouchers/verify/{code} | 6 | Huayta Fuentes, Hernan Gabriel | Done |
| US-33 | Comprobante de derivación | T-11 | Comprobante por e-mail | HTML con QR embebido enviado con Resend; guarda el correo del paciente si se solicita | 6 | Huayta Fuentes, Hernan Gabriel | Done |
| US-33 | Comprobante de derivación | T-12 | Comprobante auditable | Voucher como IAuditableEntity con CreatedAt y UpdatedAt | 4 | Huayta Fuentes, Hernan Gabriel | Done |
| US-27 | Reconocimiento de incidente | T-13 | Refactor Alerting a Incidents (dominio) | Agregado Incident, comandos y consultas de ciclo de vida; controlador bajo /api/v1/incidents | 8 | Castro Solorza, Nicolás Eduardo | Done |
| US-27 | Reconocimiento de incidente | T-14 | Migración del esquema de incidentes | IncidentsSchema renombra la tabla alert, añade columnas de auditoría y respalda los datos al arrancar | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-27 | Reconocimiento de incidente | T-15 | Centro de incidentes | Lista por institución, reconocer, filtros por estado, campana y textos en ES/EN | 5 | Castro Solorza, Nicolás Eduardo | Done |
| US-28 | Escalamiento de paciente crítico | T-16 | Escalamiento a Trauma Shock | Escalar una vez por episodio, reasignar la derivación a Trauma Shock y feedback de confirmación | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-28 | Escalamiento de paciente crítico | T-17 | Especialidad Trauma Shock | Semilla de la especialidad crítica y reglas de derivación | 4 | Huayta Fuentes, Hernan Gabriel | Done |
| US-29 | Auditoría de incidentes emitidos | T-18 | Auditoría de incidentes | IncidentAudit y reportes del turno con incidentes por estado y nivel | 5 | Castro Solorza, Nicolás Eduardo | Done |
| US-29 | Auditoría de incidentes emitidos | T-19 | Incidencias en idioma neutro | Métricas almacenadas como claves y traducidas al mostrarse; migración de registros existentes | 5 | Castro Solorza, Nicolás Eduardo | Done |
| US-10 | Consulta de historial de visitas | T-20 | Historial de visitas | Cada visita con nivel de triaje, especialidad, resultado y visita actual resaltada | 6 | Ochoa Prado, Enrique Augusto | Done |
| US-40 | Autenticación del personal | T-21 | Sesión del personal con JWT | Inicio de sesión con token en cada petición y sesión por pestaña | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-40 | Autenticación del personal | T-22 | Cuentas del personal | Tarjetas de personal con roles y turnos traducidos, buscador y filtros por rol | 5 | Ochoa Prado, Enrique Augusto | Done |
| US-54 | Registro de la institución contratante | T-23 | Registro con prueba y dos planes | Fecha de renovación de la prueba, estado de gracia y planes Esencial y Profesional en la web, la landing y el backend | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-53 | Acceso al portal según plan | T-24 | Acceso condicionado al plan | Guard de acceso que combina sesión y suscripción; pantalla de cuenta suspendida | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| US-55 | Vinculación de usuarios a la institución | T-25 | Aislamiento por institución | Institution en pacientes y episodios; listas, colas, clasificaciones, derivaciones e incidencias filtradas por la institución de la sesión | 6 | Huayta Fuentes, Hernan Gabriel | Done |
| US-55 | Vinculación de usuarios a la institución | T-26 | Identidad única por institución | DNI y correo únicos dentro de cada institución; índices compuestos creados al arrancar | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| — | Tarea técnica: internacionalización y pulido de la interfaz | T-27 | Mensajes de la API en dos idiomas | ApiMessages (.resx ES/EN), IStringLocalizer y cabecera Accept-Language desde el cliente | 6 | Castro Solorza, Nicolás Eduardo | Done |
| — | Tarea técnica: internacionalización y pulido de la interfaz | T-28 | Catálogos i18n anidados | Claves por módulo resueltas nativamente por vue-i18n; claves renombradas | 5 | Castro Solorza, Nicolás Eduardo | Done |
| — | Tarea técnica: internacionalización y pulido de la interfaz | T-29 | Pulido de la interfaz en móvil | Pacientes, panel, comprobante, acciones de derivación y sidebar con menú desplazable | 5 | Castro Solorza, Nicolás Eduardo | Done |
| — | Tarea técnica: despliegue, documentación y release | T-30 | Puertos entre bounded contexts | IClassificationLookup, IReferralLookup, IAdmissionLookup, ITriageLookup e IReferralCloser; el portal dentro de Patient Registration e IAM | 6 | Huayta Fuentes, Hernan Gabriel | Done |
| — | Tarea técnica: despliegue, documentación y release | T-31 | Documentación de la API y del repositorio | 74 operaciones con EndpointSummary, EndpointDescription y respuestas; README y LICENSE | 5 | Huayta Fuentes, Hernan Gabriel | Done |
| — | Tarea técnica: despliegue, documentación y release | T-32 | Scalar tras el proxy de Render | ForwardedHeaders para que el documento OpenAPI anuncie la dirección https pública | 4 | Huayta Fuentes, Hernan Gabriel | Done |
| — | Tarea técnica: despliegue, documentación y release | T-33 | Release 4.0.0 y 2.0.0 | Merge a main con tag y changelog en ambos repos; publicación de la web en AWS Amplify | 5 | Huayta Fuentes, Hernan Gabriel | Done |


#### 5.2.4.4. Development Evidence for Sprint Review

En esta sección se presentan los commits que evidencian el trabajo realizado durante el Sprint 4, sobre los repositorios del Web Services (triaid-platform, versiones 1.1.0 a 1.15.0 y release 2.0.0) y de la Web Application (triaid-webapp, versiones 3.1.0 a 3.15.0 y release 4.0.0). Cada commit está vinculado al identificador de la tarea de ingeniería del Sprint Backlog 4 que implementó. Los identificadores corresponden a los commits publicados en las ramas `develop` de ambos repositorios.

| Task Id | Repository | Branch | Commit Id | Commit Message | Committed on (Date) | Author |
|---------|-----------|--------|-----------|----------------|--------------------|--------|
| T-01 | triaid-webapp | develop | `bb169c1` | feat(portal): add bounded context with domain model and api | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `987a3eb` | feat(portal): add tabbed layout and shared styles | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `0e3b2a8` | feat(portal): wire routes, session guard and i18n | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `4f248eb` | fix(portal): keep header mounted across tab transitions | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `1f277d4` | style(portal): remove the pulsing halo on the current step | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `6b43c92` | fix(router): isolate the portal layout from the staff shell | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `3480fa2` | feat(patients): show the portal access code after registering | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `7995c2f` | feat(i18n): add keys for the portal code dialog | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `b9794a9` | style: add the grid background to the shell and portal | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `d314a26` | feat(reports): add the NT-158 level distribution chart | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-01 | triaid-webapp | develop | `5ea0379` | style(portal): hide the date of steps without a record | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `3efcd2b` | style(portal): restore the link style on the sign-in help | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `994a7a4` | style(portal): give the sign-in a sticky header | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `e98e75f` | style(portal): make the header and tab bar opaque | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `51ffcf3` | style(portal): force the app weight on the sign-in title | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `a71e243` | feat(patient-registration): animate the issued portal code dialog with gsap | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `e706645` | fix(patient-portal): show a retry card instead of a blank page when the overview cannot load | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `71d15f5` | fix(patient-file): always offer a new portal code and call it access code | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `f921f8f` | fix(iam): keep the patient token on portal requests when a staff session is open | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `7af68c8` | docs(changelog): add version 3.8.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `c6792d6` | refactor(patient-registration, iam)!: the patient portal lives inside its bounded contexts | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-01 | triaid-webapp | develop | `563c3fa` | docs(changelog): add version 3.15.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-02 | triaid-platform | develop | `75899b5` | feat(iam): patient identity with a 12-hour token | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-02 | triaid-platform | develop | `eed83a7` | feat(iam): patient sign-in endpoint | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-03 | triaid-platform | develop | `aba18ed` | feat(patient): enable the portal on admission | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-03 | triaid-platform | develop | `fc0f7bb` | feat(patient): return the access code on registration | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-04 | triaid-platform | develop | `8851999` | feat(portal): overview and live queue endpoints | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-04 | triaid-platform | develop | `608b11c` | feat(portal): close referral on attended and expose vitals | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-04 | triaid-platform | develop | `a2e4c51` | refactor(patient-registration): assemble the portal overview through a port per context | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-05 | triaid-webapp | develop | `d3aa331` | feat(portal): show vitals and attended state across the views | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-06 | triaid-webapp | develop | `698ee69` | feat(portal): reuse the staff language switch in the header | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-06 | triaid-webapp | develop | `5c0115f` | fix(portal): move language switch right and drop tab focus ring | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-06 | triaid-webapp | develop | `5b426b1` | style(portal): move the language switch into the header | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-07 | triaid-webapp | develop | `d3aa331` | feat(portal): show vitals and attended state across the views | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-08 | triaid-platform | develop | `0428309` | feat(vouchers): seal QR codes with AES-GCM | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-08 | triaid-platform | develop | `8eb6981` | feat(portal): expose the sealed voucher token | 25/11/2026 | Ochoa Prado, Enrique Augusto |
| T-08 | triaid-webapp | develop | `c470581` | feat(vouchers): render the sealed token on both QRs | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-webapp | develop | `b354493` | feat(portal): add sign-in, status, turn and voucher views | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-09 | triaid-webapp | develop | `2f69a24` | build: add qrcode for the voucher | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-09 | triaid-webapp | develop | `92d2be5` | refactor(portal): lay out the voucher as a document | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-09 | triaid-webapp | develop | `f55873b` | feat: start the camera on open and accept an uploaded QR | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-webapp | develop | `78b40f3` | feat(patient-registration): show the admission QR next to the issued portal code | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-webapp | develop | `2bcb1ad` | feat(specialty-assignment): send the voucher by e-mail | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-webapp | develop | `98740de` | style(voucher): keep the data in two columns and the QR centered on phones | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-09 | triaid-webapp | develop | `1913fb7` | docs(changelog): add version 3.10.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-platform | develop | `21a92c7` | feat(vouchers): resolve a scanned code into its patient | 25/11/2026 | Ochoa Prado, Enrique Augusto |
| T-10 | triaid-webapp | develop | `3c950fc` | feat: scan the voucher at admission and download the QR | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-10 | triaid-webapp | develop | `023b05a` | feat(vouchers): render a scannable QR on the referral voucher | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-11 | triaid-platform | develop | `d9bfaba` | feat(patient): add email and portal credentials | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-11 | triaid-webapp | develop | `64e93ca` | style(forms): lay out optional fields like the email | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-11 | triaid-platform | develop | `a60a981` | feat(specialty-assignment): deliver the voucher by e-mail through Resend | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-11 | triaid-platform | develop | `d478db4` | docs(changelog): add version 1.8.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-12 | triaid-platform | develop | `4e370e5` | feat(specialty-assignment): make the voucher auditable | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-13 | triaid-platform | develop | `36918da` | refactor(alert): remove unused query and command assembler classes | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `b8fbabd` | refactor(alert): rename Alert class to Incident and update related properties | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `ace3015` | refactor(incident): rename AcknowledgeAlertCommand to AcknowledgeIncidentCommand and update namespaces | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `4599b76` | refactor(incident): rename CreateAlertCommand to CreateIncidentCommand and update namespaces | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `c94f975` | refactor(incident): rename UpdateAlertCommand to UpdateIncidentCommand and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `9fb642e` | refactor(incident): rename GetActiveAlertsQuery to GetActiveIncidentsQuery and update namespaces | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `19bbac7` | feat(incident): add GetIncidentByIdQuery record for retrieving incident by ID | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `6c947d6` | feat(incident): add ListAllIncidentsQuery record for retrieving all incidents | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `c16d424` | refactor(incident): rename ClinicId value object and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `d0a60b8` | refactor(incident): rename EAlertLevel to EIncidentLevel and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `ec8a879` | refactor(incident): rename EAlertStatus to EIncidentStatus and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `86f48c1` | refactor(incident): rename AlertStatus to IncidentStatus and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `acef0fe` | refactor(incident): rename IAlertRepository to IIncidentRepository and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `48e5f8a` | refactor(incident): rename AlertRepository to IncidentRepository and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `f5eb5c0` | refactor(incident): rename AlertCommandService to IncidentCommandService and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `e107214` | feat(incident): add IncidentQueryService for handling read-only queries related to incidents | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `5af0200` | refactor(incident): rename CreateAlertResource to CreateIncidentResource and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `44454c1` | refactor(incident): rename AlertResource to IncidentResource and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `0188d21` | refactor(incident): rename AlertsController to IncidentController and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `44da499` | feat(incident): add AcknowledgeIncidentCommandFromResourceAssembler for command construction | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `dff5d48` | refactor(incident): rename AlertCommandFromResourceAssemblers to IncidentCommandFromResourceAssemblers and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `fc3a238` | refactor(incident): rename AlertResourceFromEntityAssembler to IncidentResourceFromEntityAssembler and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `71994cb` | refactor(incident): replace Alerting services with Incidents services in Program.cs | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `626b082` | refactor(project): update folder path from Alerting to Incidents in API project file | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `da1375e` | refactor(device): remove DeviceAssembler class and its related methods | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `13edbd3` | refactor(incident): enhance Incident class with new constructor and documentation | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `5fd501e` | refactor(incident): introduce IncidentsError enum for error handling | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `6d0d76b` | refactor(incident): add IncidentCreatedEvent record for incident creation event | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `51690c6` | feat(incident): add IncidentId value object for strongly typed incident identifiers | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `690ba97` | refactor(incident): rename FindActiveAlertsAsync to FindActiveIncidentsAsync and add cancellation token to GetByIdAsync | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `dbe0a94` | refactor(incident): update ModelBuilderExtensions for Incident aggregate mapping and value objects | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `bbe5f0e` | refactor(incident): streamline IncidentRepository methods and update FindActiveAlertsAsync to FindActiveIncidentsAsync | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `6a90286` | refactor(incident): update AcknowledgeIncidentCommand to use IncidentId and improve documentation | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `737f5a7` | refactor(incident): update CreateIncidentCommand to include IncidentId and enhance documentation | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `9aea6a2` | refactor(incident): update UpdateIncidentCommand to use IncidentId and enhance documentation | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `9640048` | refactor(incident): update GetIncidentByIdQuery to use IncidentId | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `d145c60` | refactor(incident): enhance documentation in IncidentRepository methods | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `cb03ae7` | refactor(incident): add IIncidentCommandService interface for incident command handling | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `6725987` | refactor(incident): update IncidentCommandService to use Result type and enhance error handling | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `9559405` | refactor(incident): update IncidentQueryService to enhance documentation and improve method signatures | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `19d50ae` | refactor(incident): add IIncidentQueryService interface for incident retrieval operations | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `80cf489` | refactor(incident): update terminology in Incident class to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `3a70888` | refactor(incident): update parameter documentation in CreateIncidentCommand to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `585f6a5` | refactor(incident): update documentation in GetActiveIncidentsQuery to replace 'alerts' with 'incidents' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `3d68447` | refactor(incident): update documentation in EIncidentLevel to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `850d573` | refactor(incident): update documentation in EIncidentStatus to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `232ca33` | refactor(incident): update documentation in IncidentStatus to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `635f07f` | refactor(incident): update documentation in IIncidentRepository to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `a0ce052` | refactor(incident): update documentation in CreateIncidentResource to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `cafe615` | refactor(incident): update documentation in IncidentResource to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `eb4eaa8` | refactor(incident): update method parameter in AcknowledgeIncidentCommandFromResourceAssembler to replace 'alertId' with 'incidentId' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `8074889` | refactor(incident): update documentation in IncidentCommandFromResourceAssemblers to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `09db0ad` | refactor(incident): update documentation in IncidentResourceFromEntityAssembler to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `218e58b` | refactor(incident): add IncidentsActionResultAssembler for handling action results | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `5644069` | refactor(incident): remove IncidentController to streamline incident management | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `281252f` | refactor(incident): introduce IncidentsController for managing incident lifecycle | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `1ff6e7e` | refactor(incident): update service registrations to use interfaces for command and query services | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-13 | triaid-platform | develop | `3720d02` | fix(incidents): value-conversion mapping, legacy table upgrade and ORM hydration | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-13 | triaid-platform | develop | `a6b2943` | docs(changelog): add version 1.1.0 entry | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-13 | triaid-platform | develop | `0c62564` | docs(changelog): add version 1.2.0 entry | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-14 | triaid-platform | develop | `3720d02` | fix(incidents): value-conversion mapping, legacy table upgrade and ORM hydration | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-webapp | develop | `ae03814` | refactor(incidents)!: rename the alerting context to incidents | 22/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-15 | triaid-webapp | develop | `e54eb6d` | refactor(incidents): rename the alert vocabulary in the ui and i18n | 22/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-15 | triaid-webapp | develop | `bc03e3f` | docs(changelog): add version 3.4.0 entry | 22/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-15 | triaid-webapp | develop | `a68c0a4` | fix(incidents): hide acknowledged incidents from the board | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-15 | triaid-webapp | develop | `602f2f6` | style(incidents): color closed cards by state | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-15 | triaid-webapp | develop | `ec27de9` | style(incidents): drop the redundant state badge | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-15 | triaid-webapp | develop | `26be4cb` | feat(incidents): point to the renamed incidents endpoint | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-webapp | develop | `300855d` | docs(changelog): add version 3.5.0 entry | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-webapp | develop | `d857b6d` | fix(triage): show the blood pressure once in the out-of-range notice and keep one open incident per patient | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-platform | develop | `ce6f3a2` | docs(changelog): add version 1.11.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-15 | triaid-webapp | develop | `6aaea5b` | fix(i18n): say incidentes instead of incidencias in Spanish | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-webapp | develop | `a0dd146` | fix(incidents): keep resolved and escalated incidents as closed cards | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-16 | triaid-platform | develop | `759fba9` | refactor(incident): rename EscalateAlertCommand to EscalateIncidentCommand and update namespaces | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-platform | develop | `4c4a095` | refactor(incident): rename EscalateAlertResource to EscalateIncidentResource and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-platform | develop | `7c3ad6a` | feat(incident): add EscalateIncidentCommandFromResourceAssembler for command construction | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-platform | develop | `9f50cd8` | refactor(incident): update EscalateIncidentCommand to include IncidentId and enhance documentation | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-platform | develop | `05f0355` | refactor(incident): update documentation in EscalateIncidentResource to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-platform | develop | `24aa2c5` | refactor(incident): update method parameter in EscalateIncidentCommandFromResourceAssembler to replace 'alertId' with 'incidentId' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-16 | triaid-webapp | develop | `7ca7b03` | fix(incidents): escalate the episode to Trauma Shock and raise one incident per patient | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-16 | triaid-webapp | develop | `8685e1c` | fix(incidents): hide escalated incidents with the closed filter | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-16 | triaid-webapp | develop | `b67b0b0` | fix(incidents, referrals): keep pre-tenancy referrals visible and play the closing motion when escalating | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-16 | triaid-webapp | develop | `cb6b33c` | docs(changelog): add version 3.6.0 entry | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-17 | triaid-platform | develop | `e5fc601` | fix(specialty-assignment): seed the Trauma Shock specialty | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-17 | triaid-platform | develop | `e035e65` | docs(changelog): add version 1.3.0 entry | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-18 | triaid-platform | develop | `55c1ec0` | refactor(incident): add audit timestamps to Incident aggregate | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-19 | triaid-platform | develop | `bccb348` | refactor(incident): rename AlertMetric to IncidentMetric and update namespace | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-19 | triaid-platform | develop | `c578cf5` | refactor(incident): update documentation in IncidentMetric to replace 'alert' with 'incident' | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-19 | triaid-webapp | develop | `ff1da28` | fix(incidents): store triggers as language-neutral keys and translate them on display | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-19 | triaid-webapp | develop | `78d1d36` | docs(changelog): add version 3.12.0 entry | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-20 | triaid-platform | develop | `bc36dd9` | feat(triage-classification): add the assigned state so an approved suggestion persists | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-20 | triaid-platform | develop | `8646ca5` | docs(changelog): add version 1.4.0 entry | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-20 | triaid-webapp | develop | `8478873` | feat(patient-file): show what happened on each visit, and translate device names | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-21 | triaid-webapp | develop | `d20c8c5` | feat(iam): sign the staff in with a JWT sent on every request | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-22 | triaid-webapp | develop | `6d7eb73` | feat(iam): show the staff as person cards with translated roles | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-22 | triaid-webapp | develop | `ca8be2f` | feat(iam): make the staff list searchable with role chips | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-22 | triaid-webapp | develop | `4830077` | feat(iam): match the staff list to the patients list | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-22 | triaid-webapp | develop | `969ba63` | fix(i18n): translate the devices hint, the profile role and shift, and the staff form options in Spanish | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-23 | triaid-webapp | develop | `53743ef` | fix(subscription): keep the trial when the auto-charge fails | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-23 | triaid-platform | develop | `b1d4504` | chore(subscription): drop the institutional plan from the catalog | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-23 | triaid-platform | develop | `d877bf5` | docs(changelog): add version 1.9.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-23 | triaid-webapp | develop | `02aa0fe` | feat(plans): offer the Essential and Professional plans only | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-23 | triaid-webapp | develop | `db36a79` | fix(register): center the plan step button and describe the institutional plan with what the product has | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-24 | triaid-webapp | develop | `0e3b2a8` | feat(portal): wire routes, session guard and i18n | 23/11/2026 | Ochoa Prado, Enrique Augusto |
| T-24 | triaid-webapp | develop | `53743ef` | fix(subscription): keep the trial when the auto-charge fails | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-25 | triaid-platform | develop | `190b754` | fix(specialty-assignment): tag referrals with the institution of the staff member when referring | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | develop | `7209986` | docs(changelog): add version 1.5.0 entry | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | develop | `484fb4c` | feat(tenancy): tag patients and episodes with their institution and scope clinical reads to it | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | develop | `6388d39` | docs(changelog): add version 1.6.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | develop | `a3744fe` | feat(patient): make the dni and e-mail unique per institution | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-25 | triaid-platform | develop | `245c984` | docs(changelog): add version 1.7.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-26 | triaid-platform | develop | `a3744fe` | feat(patient): make the dni and e-mail unique per institution | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-27 | triaid-platform | develop | `fd4fe90` | feat(localization): answer API messages in the client's language | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-27 | triaid-platform | develop | `5264279` | docs(changelog): add version 1.10.0 entry | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-27 | triaid-webapp | develop | `97cd2c7` | feat(api): send the UI language to the API so its messages follow it | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-27 | triaid-webapp | develop | `07f944b` | docs(changelog): add version 3.13.0 entry | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-28 | triaid-webapp | develop | `ba7fe4e` | fix(i18n): name the triage reason shown when no urgency criterion applies | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-28 | triaid-webapp | develop | `c823a20` | refactor(i18n): nest the locale catalogs and drop the custom message resolver | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-28 | triaid-webapp | develop | `615af50` | docs(changelog): add version 3.14.0 entry | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-28 | triaid-webapp | develop | `de99b47` | docs(changelog): order the entries newest first and fix the 3.13.0 and 3.14.0 dates | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `a467dc8` | fix(panel): count waiting patients per specialty from referrals | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | develop | `6ce8a1c` | fix(panel): match classifications by episode id | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | develop | `fc698d0` | style(patients): optional hints on their own line | 24/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | develop | `8b3c842` | fix(referrals): fetch the referral of the episode and show its destination | 25/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | develop | `289e8f3` | fix(panel): derive the referred state from referrals | 25/11/2026 | Ochoa Prado, Enrique Augusto |
| T-29 | triaid-webapp | develop | `0d6aa16` | fix(referrals): skip broken symptom entries on existing referrals | 25/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `59b872a` | fix(patients): import the modal motion composable | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `8cfb96a` | fix(patients): keep the code dialog inside the page root | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `edd287d` | fix(panel): reserve the level column for unclassified rows | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `5c9509b` | style(panel): remove the underline on row buttons | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `c491fa0` | style(patients): give the mobile actions room | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `74ee1ac` | style(panel): scroll the episodes list on mobile | 26/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `4c2ca86` | fix(triage): keep an approved suggestion on reload and read the episode classification as a record | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `d9b78e1` | style: polish the suggestion buttons, the specialty queue tiles and the issued code dialog | 27/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `2996c01` | fix: findings from the end-to-end walkthrough | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `a315a12` | fix(panel, patients, reports, patient-file): show a skeleton instead of intermediate states while sources load | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `e39096c` | docs(changelog): add version 3.7.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `ac42d68` | docs(changelog): add version 3.9.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-29 | triaid-webapp | develop | `0a33e2b` | style(mobile): stack the referral actions and keep the sidebar sign-out clear of the system navigation bar | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-29 | triaid-webapp | develop | `f3d14e5` | fix(mobile): keep the sidebar sign-out reachable under the browser toolbar | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-29 | triaid-webapp | develop | `7990cf7` | fix(mobile): pin the account block and sign-out below a scrolling sidebar menu | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-29 | triaid-webapp | develop | `e0d91cb` | docs(changelog): add version 3.11.0 entry | 28/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-30 | triaid-platform | develop | `83a1826` | refactor(incident): rename AlertingContextConfigurationExtensions to IncidentContextConfigurationExtensions and update related references | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-30 | triaid-platform | develop | `4c1bf32` | refactor(database): remove Alerting namespace and add Incidents namespace in AppDbContext | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-30 | triaid-platform | develop | `86f40e8` | refactor(incident): update AppDbContext to apply incidents configuration | 25/11/2026 | Castro Solorza, Nicolás Eduardo |
| T-30 | triaid-platform | develop | `8cbf05c` | refactor: keep every bounded context behind the ports its clients declare | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-30 | triaid-platform | develop | `12a23a9` | docs(changelog): add version 1.12.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-30 | triaid-platform | develop | `f98a76e` | docs(changelog): add version 1.13.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-platform | develop | `a0229b3` | docs(api): document every endpoint for Scalar | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-platform | develop | `2a646f4` | docs(changelog): add version 1.14.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-platform | develop | `119cc12` | docs: add project README and MIT license | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-platform | develop | `a1408b6` | docs(changelog): add version 1.15.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-31 | triaid-platform | develop | `0d706de` | docs(changelog): drop the duplicated separators between entries | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | develop | `d598982` | fix(api): trust the proxy headers so Scalar uses the public https address | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-32 | triaid-platform | develop | `57ecddd` | docs(changelog): add version 1.13.1 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-33 | triaid-platform | main | `bcc2b46` | chore(release): prepare version 2.0.0 | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-33 | triaid-webapp | main | `70d72a5` | docs(changelog): add version 4.0.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-34 | triaid-webapp | develop | `3f41e94` | refactor(portal): end the care timeline at the specialty handoff | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |
| T-34 | triaid-webapp | develop | `6afb48c` | docs(changelog): add version 3.16.0 entry | 28/11/2026 | Huayta Fuentes, Hernan Gabriel |

**Correcciones posteriores al cierre del sprint.** Durante la validación con el producto desplegado (29 y 30 de noviembre) se detectaron y corrigieron los siguientes defectos sobre la rama `develop`; se registran fuera del Sprint Backlog por haberse resuelto después de la revisión, y cada versión tiene su entrada en el changelog del repositorio correspondiente.

| Repositorio | Versión | Corrección | Commits |
| :--- | :--- | :--- | :--- |
| triaid-platform (Web Services) | 1.16.0 | Acepta una especialidad distinta de la sugerida en la primera derivación cuando el personal envía el motivo (US32) | `d32e715` |
| triaid-platform (Web Services) | 1.17.0 | `PUT /episodes/{id}` valida que el cuerpo sea el objeto `vitals` (responde `400` en vez de ignorarlo) y no expone episodios de otra institución | `e132b1d` |
| SoliDevs-WebApplication_Tri-aid | 3.17.0 | La derivación envía el motivo del cambio de especialidad | `16817e1` |
| SoliDevs-WebApplication_Tri-aid | 3.18.0 | Portal del Paciente: la prioridad se muestra solo cuando el personal confirma la clasificación | `73f4327` |
| SoliDevs-WebApplication_Tri-aid | 3.18.1 | Recarga automática cuando un despliegue deja obsoletos los módulos cargados | `916e45f` |
| SoliDevs-WebApplication_Tri-aid | 3.18.2 | Portal del Paciente: horas de llegada, clasificación y derivación en la zona horaria local | `beb596b` |
| SoliDevs-WebApplication_Tri-aid | 3.18.3 / 3.18.4 | Sección Dispositivos resaltada en el menú y servida en `/devices` | `19cdc35`, `5b34ab3` |

#### 5.2.4.5. Execution Evidence for Sprint Review

Las siguientes capturas muestran el flujo completo del Sprint 4 verificado de punta a punta sobre el stack desplegado (API en Render y aplicación web en Firebase).

**Figura 1. Inicio de sesión del Portal del Paciente con DNI o correo y código de acceso**
<div align="center">
  <img src="../assets/sprint4/portal-login.png">
</div>

**Figura 2. Mi estado: episodio, nivel de prioridad explicado, signos vitales y derivación (escritorio y móvil)**
<div align="center">
  <img src="../assets/sprint4/portal-status.png">
</div>
<div align="center">
  <img src="../assets/sprint4/portal-status-mobile.png">
</div>

**Figura 3. Mi turno: posición en la cola de la especialidad con actualización en vivo**
<div align="center">
  <img src="../assets/sprint4/portal-turn.png">
</div>

**Figura 4. Comprobante de derivación con el QR sellado, consultado desde el portal del paciente**
<div align="center">
  <img src="../assets/sprint4/portal-voucher.png">
</div>

**Figura 5. Comprobante recibido por correo electrónico con el QR embebido**
<div align="center">
  <img src="../assets/sprint4/voucher-email.png">
</div>

**Figura 6. Escáner de QR en admisión: el código verificado abre la ficha del paciente**
<div align="center">
  <img src="../assets/sprint4/voucher-scanner.png">
</div>

**Figura 7. Centro de incidentes con reconocimiento, filtros por estado y textos en el idioma del usuario**
<div align="center">
  <img src="../assets/sprint4/incidents-center.png">
</div>

**Figura 8. Incidente escalado a Trauma Shock con reasignación de la derivación**
<div align="center">
  <img src="../assets/sprint4/incidents-escalated.png">
</div>

**Figura 9. Reportes del turno con la distribución NT-158 y los incidentes**
<div align="center">
  <img src="../assets/sprint4/reports.png">
</div>

**Figura 10. Lista de pacientes en móvil con aislamiento por institución**
<div align="center">
  <img src="../assets/sprint4/patients-mobile.png">
</div>

#### 5.2.4.6. Services Documentation Evidence for Sprint Review

Durante el Sprint 4 la API se documentó por completo con OpenAPI: cada una de las **74 operaciones** declara `EndpointSummary`, `EndpointDescription` y sus tipos de respuesta con `ProducesResponseType`, siguiendo la plantilla del curso, y el documento se publica con **Scalar** detrás del proxy TLS de Render.

- **Scalar UI (documentación interactiva):** https://triaid-api.onrender.com/scalar/v1
- **Especificación OpenAPI (JSON):** https://triaid-api.onrender.com/openapi/v1.json
- **README del repositorio (arquitectura, contextos y endpoints):** https://github.com/upc-pre-1ASI0730-2620-8155-SoliDevs/TriAid-Platform

**Figura 11. Operación documentada en Scalar con resumen, descripción, parámetros, body y respuestas tipadas**
<div align="center">
  <img src="../assets/sprint4/scalar-endpoint.png">
</div>

Endpoints incorporados o modificados durante este Sprint:

| Bounded Context | Acción | Verbo HTTP | Sintaxis de llamada | Parámetros | Ejemplo de Request | Response |
|---|---|---|---|---|---|---|
| Patient Registration | Iniciar sesión del paciente | POST | `/api/v1/auth/patient/login` | Body `{identifier, password}` | `{"identifier":"70085972","password":"RSQDENYG"}` | `200 OK` · datos del paciente + token |
| Patient Registration | Paciente actual | GET | `/api/v1/auth/patient/me` | Bearer (paciente) | — | `200 OK` · `PatientResource` |
| Patient Registration | Habilitar portal / rotar código | POST | `/api/v1/patients/{patientId}/portal` | Body `{email}` | `{"email":null}` | `201 Created` · `{patientId, email, accessCode}` |
| Patient Registration | Resumen del portal | GET | `/api/v1/portal/overview` | Bearer (paciente) | — | `200 OK` · paciente, episodio, clasificación, derivación, cola, signos |
| Patient Registration | Posición en cola | GET | `/api/v1/portal/queue` | Bearer (paciente) | — | `200 OK` · `{ahead, total, estimatedWaitMinutes}` |
| Specialty Assignment | Emitir comprobante sellado | POST | `/api/v1/vouchers/referral/{referralId}/issue` | Bearer (personal) | — | `200 OK` · `{referralId, episodeId, token}` |
| Specialty Assignment | Verificar QR escaneado | GET | `/api/v1/vouchers/verify/{code}` | Bearer (personal) | `GET /api/v1/vouchers/verify/TRI-AID…` | `200 OK` · episodio, paciente, derivación · `404` |
| Specialty Assignment | Enviar comprobante por correo | POST | `/api/v1/vouchers/referral/{referralId}/email` | Body `{email, attachToPatient}` | `{"email":"patient@mail.com","attachToPatient":true}` | `200 OK` · `503` sin configurar · `502` rechazado |
| Incidents | Listar incidentes | GET | `/api/v1/incidents?state=…` | Bearer (personal) | `GET /api/v1/incidents?state=Escalated` | `200 OK` · `IncidentResource[]` |
| Incidents | Registrar incidente | POST | `/api/v1/incidents` | Body `CreateIncidentResource` | `{"episodeId":"21","metric":"spo2","measuredValue":"85","safeRange":"≥ 95"}` | `201 Created` |
| Incidents | Reconocer, escalar o cerrar | PUT | `/api/v1/incidents/{id}` | Body `UpdateIncidentResource` | `{"status":"Acknowledged","notes":"…"}` | `200 OK` · `409` transición inválida |
| Patient Registration | Listar pacientes por institución | GET | `/api/v1/patients` | Bearer (personal) | — | `200 OK` · solo la institución de la sesión |
| Subscription | Planes disponibles | GET | `/api/v1/plans` | — | — | `200 OK` · Esencial y Profesional |

#### 5.2.4.7. Software Deployment Evidence for Sprint Review

Durante este Sprint se mantuvo el stack productivo del Sprint 3 y se añadieron la publicación de releases y un segundo proveedor de hosting exigido por el curso:

- **Web Services (.NET 10, Docker):** Render, https://triaid-api.onrender.com — versiones 1.1.0 a 1.15.0 desplegadas de forma continua sobre `develop`; release **2.0.0** en `main`.
- **Base de datos MySQL gestionada (Aiven):** esquemas de incidencias, institución y comprobante actualizados al arrancar sin tiempo de caída.
- **Web Application (Vue 3):** Firebase Hosting, https://triaid-solidevs.web.app — versiones 3.1.0 a 3.15.0 sobre `develop`.
- **AWS Amplify (requisito del curso):** aplicación `triaid-webapp` conectada a GitHub, rama `main`, con despliegue automático del release **4.0.0**; variables de entorno `VITE_TRIAGE_PLATFORM_API_URL` y `node=22`.
- **Landing Page:** GitHub Pages, actualizada con los dos planes vigentes.

**Figura 12. Web Services desplegados en Render con la última versión de `develop`**
<div align="center">
  <img src="../assets/endpoints/render_backend.png">
</div>

**Figura 13. Interfaz Scalar pública sobre https tras la corrección de cabeceras de proxy**
<div align="center">
  <img src="../assets/sprint4/scalar-public-https.png">
</div>

**Figura 14. Aplicación web en AWS Amplify conectada a la rama `main` (release 4.0.0)**
<div align="center">
  <img src="../assets/sprint4/amplify-release.png">
</div>

#### 5.2.4.8. Team Collaboration Insights during Sprint

Para el desarrollo de este cuarto sprint los integrantes contribuyeron de manera activa en los repositorios de Web Services y Web Application. La evidencia siguiente corresponde a la ventana del 21/11 al 28/11/2026 y muestra los commits, pull requests y revisiones cruzadas del equipo en GitHub:

<div align="center">
  <img src="../assets/insights/fig-github-insights-av3.png">
</div>

Nicolás Castro lideró la refactorización del bounded context Alerting hacia Incidents y la internacionalización; Enrique Ochoa lideró el Portal del Paciente en la aplicación web, el historial de visitas y las cuentas del personal; Hernan Huayta lideró el portal y los comprobantes en la API, el aislamiento por institución, los puertos entre contextos, la documentación y los releases. El patrón de colaboración mantuvo un líder por aspecto según la matriz LACX, con revisiones cruzadas por pull requests y verificaciones de punta a punta sobre el stack desplegado antes de cada merge a `develop`.
