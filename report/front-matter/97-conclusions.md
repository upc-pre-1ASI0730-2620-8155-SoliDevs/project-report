# Conclusiones

---
## Conclusiones y Recomendaciones

---
### Conclusiones

- El proceso de needfinding permitió al equipo comprender en profundidad el problema real del triaje en emergencias: mediante entrevistas a ambos segmentos objetivo, el análisis competitivo y la técnica Event Storming, se identificó con evidencia que el registro manual en papel, la doble digitación, la demora en detectar casos críticos y la falta de información del paciente son las principales causas de lentitud y error en el servicio; las entrevistas de validación realizadas al cierre (§5.3) confirmaron que esas carencias siguen vigentes en la práctica ("no me decían en qué sala estaba, simplemente no me llamaban") y que los usuarios perciben Tri-Aid como una solución a ese dolor.
- La aplicación de Lean UX (problem statements, assumptions, hypotheses y Lean UX Canvas) orientó las decisiones del equipo hacia las necesidades reales de los segmentos, evitando desarrollar funcionalidades sin sustento; cada User Story del Product Backlog proviene de una hipótesis validada con entrevistas y del Impact Map construido a partir de los Business Goals, y la retrospectiva de cada sprint permitió descartar suposiciones que la evidencia no sostenía (por ejemplo, el plan Institucional y la promesa de multi-sede, retirados al comprobar que no respondían a los segmentos entrevistados).
- La modelación del dominio mediante Big Picture EventStorming y Design-Level EventStorming permitió identificar los bounded contexts, commands, events, policies y aggregates del proceso de triaje, estableciendo un lenguaje ubicuo compartido que se refleja de manera consistente en la arquitectura, los diagramas de clases y el diseño de la base de datos; el renombrado del contexto Alerting a Incidents durante el ciclo mostró que el modelo evolucionó junto con el entendimiento del negocio sin romper la implementación.
- La arquitectura de software orientada al dominio, documentada con diagramas C4 (contexto, contenedores y componentes) elaborados en Structurizr DSL, y los diagramas de clases y de base de datos elaborados con PlantUML, proporcionaron al equipo una visión clara y completa del sistema antes de implementar; al cierre, la API .NET organiza siete bounded contexts con sus cuatro capas y se comunica entre contextos únicamente a través de puertos declarados por el cliente e implementados por el contexto dueño del dato (`IClassificationLookup`, `IAdmissionLookup`, `ITriageLookup`, `IReferralCloser`, `IPatientDirectory`), de modo que ningún agregado cruza una frontera y cada contexto puede evolucionar de forma independiente.
- La implementación completa del producto demuestra la capacidad del equipo de traducir los requerimientos en un sistema funcional de punta a punta: la API REST desplegada en Render con MySQL gestionado (release 2.0.0), la aplicación web en Vue 3 desplegada en Firebase Hosting y AWS Amplify (release 4.0.0) y la Landing Page en GitHub Pages cubren el flujo clínico completo —registro del paciente, captura de signos vitales, clasificación asistida con NT-158, derivación con cola por especialidad, comprobante sellado con QR, incidentes clínicos con escalamiento y portal del paciente— verificado sobre el stack productivo en cada sprint.
- El Sprint 4 cerró el ciclo con las funcionalidades que diferencian a Tri-Aid: el Portal del Paciente mantiene informado al paciente sobre su estado, turno y comprobante desde su celular; el comprobante de derivación viaja como un token sellado (AES-256-GCM) que el personal escanea en admisión y que puede enviarse por correo electrónico; y el aislamiento por institución garantiza que cada hospital solo vea sus propios pacientes, episodios, derivaciones e incidentes, con DNI y correo únicos por institución, lo que convierte la plataforma en un servicio multi-institución listo para operar.
- Las entrevistas de validación con usuarios reales de ambos segmentos confirmaron la propuesta de valor: el personal de triaje describió el flujo de la aplicación como "bastante similar" al de su hospital y afirmó que le ahorra pasos frente a su trabajo actual, mientras que los pacientes entendieron el flujo sin explicación previa, valoraron las explicaciones de la prioridad y del comprobante, y señalaron como mejoras concretas la vinculación automática de los dispositivos, un código de acceso personal para la privacidad de los datos y la posibilidad de consultar el diagnóstico y las recomendaciones al final de la atención; estas observaciones se incorporaron a la evaluación según heurísticas (§5.3.3) y al Product Backlog.
- El trabajo colaborativo basado en la matriz de liderazgo y colaboración (LACX) y la distribución de responsabilidades por bounded contexts permitió que cada integrante liderara sus entregables y aportara a los de los demás, evidenciado en el registro de contribuciones de los cuatro repositorios y en el Student Outcome del equipo; la gestión de la configuración de software (GitFlow con ramas por característica y merges `--no-ff`, Conventional Commits, Semantic Versioning con un tag por versión y un changelog por repositorio) garantizó la trazabilidad de cada cambio y la atribución correcta del aporte de cada integrante a lo largo de todo el ciclo.

### Recomendaciones

- Incorporar al Product Backlog las mejoras surgidas de la validación: vincular automáticamente los dispositivos disponibles al episodio del paciente, ofrecer un código de acceso personal para el portal, mostrar el diagnóstico y las recomendaciones del médico en el comprobante, y permitir el registro del paciente desde el propio hospital, priorizándolas según el esfuerzo y el impacto señalado por los entrevistados.
- Integrar los dispositivos médicos reales (tensiómetro, oxímetro, pulsímetro y termómetro) mediante el bounded context Devices y un protocolo de comunicación estándar (MQTT o BLE a través de una pasarela), sustituyendo la simulación actual, y validar la lectura automática en un servicio de emergencia antes de ofrecer la funcionalidad como diferenciale comercial.
- Diseñar e implementar la integración con los sistemas HIS institucionales a través de un puerto de salida en el bounded context Patient Registration, evitando la duplicidad de registros y aprovechando la infraestructura que las clínicas privadas ya tienen operativa; el patrón de puertos entre contextos ya aplicado en la API facilita esa incorporación.
- Verificar un dominio propio en el proveedor de correo electrónico transaccional para habilitar el envío del comprobante de derivación a los pacientes reales, y complementarlo con SMS para los pacientes sin correo, manteniendo el comprobante sellado con QR como mecanismo de verificación en admisión.
- Continuar la evaluación según heurísticas en cada entrega con usuarios de ambos segmentos, midiendo la severidad de los problemas detectados y verificando su corrección en la versión siguiente, de modo que la experiencia de usuario evolucione con evidencia y no solo con la intuición del equipo.
- Mantener el registro de control de versiones y el Student Outcome actualizados en cada entrega, acumulando las conclusiones por avance, de modo que la evidencia del trabajo en equipo quede documentada de forma continua y sirva de base para la acreditación del Student Outcome ABET.

---

## Video About-the-Team

---

### Resumen del video
En esta sección, se presenta un video que documenta de manera audiovisual el proceso del trabajo realizado a lo largo del proyecto, detallando cada actividad planificada y ejecutada. Asimismo se presenta los testimonios de cada uno de los integrantes del equipo en donde mencionan su aporte y colaboración en el proyecto.

### Enlaces de Publicación
| Elemento                  | Detalle                                                             |
|---------------------------|---------------------------------------------------------------------|
| Título del video          | `` |
| Plataforma de publicación | Microsoft Stream / SharePoint y YouTube                             |
| URL Microsoft Stream      |                                           |
| URL Youtube               |                                           |
| Duración                  |                                                            |
| Fecha de publicación |                                                           |

### Evidencia fotográfica del video
La siguiente captura corresponde al Video About-the-Team publicado para el cierre TF:
<p align="left">
   <img src="">
</p>

### Pauta de Secuencias de Contenido (Timing)
A continuación, se detalla la estructura del video indicando el momento exacto de inicio de cada bloque, el cual incluye el desarrollo del proyecto y los testimonios ante cámara de cada integrante:

| Timing (hh:mm:ss)   | Secuencia de contenido                                                                                                                                           | Detalles                                                                                                                                                         |
|---------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| 00:00:00 - 00:0: |  |  |
| 00:0:0 - 00:0:0 | Testimonio de                                                                                                                  |                                                                     |
| 00:0: - 00:0:0 | Testimonio de                                                                                                                       |                                                                    |
| 00:0: - 00:0: | Testimonio de                                                                                                                      |                                                                      |
| 00:0: - 00:0:0 | Testimonio de                                                                                                                    |                                                                  |
