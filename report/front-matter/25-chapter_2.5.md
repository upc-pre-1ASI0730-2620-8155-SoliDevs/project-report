## 2.5. Ubiquitous Language

El **Ubiquitous Language** será una herramienta esencial en nuestro trabajo, ya que nos permitirá establecer un lenguaje común y compartido entre todos los miembros del equipo y *stakeholders*, facilitando la comunicación, evitando ambigüedades y asegurando la comprensión de los conceptos clave del proceso de triaje y del negocio en nuestro proyecto.

| Término (EN) | Definición |
|---|---|
| Patient | Persona registrada en el sistema que atraviesa el proceso de triaje y cuyos signos vitales son capturados y evaluados. |
| Triage | Proceso asistencial inicial de evaluar los signos vitales de un paciente y clasificar su nivel de prioridad de atención. |
| Triage Queue | Lista ordenada de pacientes en espera de evaluación o clasificación en el servicio de emergencia para gestionar su atención según prioridad y orden de llegada. |
| Triage Shift | Jornada u horario operativo durante el cual el personal de triaje atiende pacientes, registra signos vitales, emite clasificaciones, gestiona alertas y genera reportes de actividad. |
| Triage Staff | Profesional de la salud encargado de registrar al paciente, sincronizar sus mediciones fisiológicas, revisar los resultados obtenidos y gestionar su derivación inicial. |
| Attending Physician | Profesional médico responsable de validar los signos vitales, evaluar las sugerencias del sistema y tomar la decisión clínica definitiva sobre el área de derivación del paciente. |
| Medical Institution | Entidad prestadora de servicios de salud —como clínicas, hospitales medianos o postas médicas— que opera procesos de atención inicial y triaje de pacientes. |
| Institution Administrator | Persona responsable de gestionar dentro de la plataforma las cuentas del personal, los dispositivos clínicos habilitados y la suscripción de la institución médica. |
| Emergency Profile | Registro rápido creado para identificar y atender inicialmente a un paciente en emergencia cuando no es posible realizar o completar de inmediato su identificación ordinaria. |
| Identity Regularization | Proceso mediante el cual se completa, corrige o vincula formalmente la identidad definitiva de un paciente registrado inicialmente bajo un perfil temporal de emergencia. |
| Vital Signs | Mediciones fisiológicas fundamentales del paciente (presión arterial, frecuencia cardiaca, frecuencia respiratoria, temperatura corporal, saturación de oxígeno) capturadas o ingresadas para su evaluación. |
| Measurement Instrument | Dispositivo físico utilizado en triaje para medir los signos vitales del paciente y transmitir o sincronizar las lecturas hacia la plataforma. |
| Device Reading Synchronization | Acción clínica de transferir y vincular los valores fisiológicos capturados por los instrumentos de medición con el registro activo del paciente en triaje. |
| Manual Contingency Entry | Registro directo de los signos vitales del paciente realizado por el personal de salud cuando no es posible obtenerlos mediante dispositivos automáticos o durante una contingencia operativa. |
| Vital Signs Reading | Conjunto de valores fisiológicos capturados o ingresados para un paciente en un momento dado, sujeto a confirmación o rechazo antes de emplearse para clasificar o alertar. |
| Reading Confirmation / Rejection | Acción del personal de triaje para validar como válida una lectura de signos vitales o descartarla por considerarla errónea, inconsistente o no representativa. |
| MINSA Standard | Parámetros normativos y rangos fisiológicos oficiales establecidos por el Ministerio de Salud (MINSA) del Perú para determinar si los valores obtenidos en triaje son normales o anómalos. |
| Priority Classification | Nivel de urgencia asignado al paciente al comparar sus signos vitales confirmados contra los rangos normativos vigentes (como el estándar MINSA). |
| Classification Modification | Cambio realizado por el personal de triaje sobre el nivel de prioridad sugerido por el sistema, respaldado por una justificación clínica obligatoria según el criterio profesional. |
| Out-of-Range Alert | Notificación inmediata que se activa cuando un signo vital del paciente se sale de los rangos clínicos establecidos. |
| Alert Acknowledgment / Resolution | Acciones mediante las cuales el personal de salud toma conocimiento formal de una alerta clínica activa y registra su atención o cierre operativo. |
| Referral Suggestion | Recomendación orientativa de área o especialidad médica generada a partir del análisis de los valores fisiológicos del paciente frente a los estándares clínicos vigentes, sujeta al criterio del médico. |
| Specialty Assignment | Decisión y proceso de derivar al paciente hacia el área o especialidad médica correspondiente según su clasificación de triaje y evaluación médica. |
| Area Queue | Lista de espera de pacientes asignados o derivados hacia una especialidad o área clínica específica dentro de la institución médica. |
| Referral Reassignment | Cambio del área o especialidad médica originalmente asignada a un paciente hacia otra área clínica adecuada según evaluación o disponibilidad operativa. |
| Triage Report Sheet | Documento clínico generado al finalizar el triaje que consolida los datos del paciente, los signos vitales registrados, las observaciones y el área de derivación asignada. |
| Patient Access QR Code | Identificador visual único generado durante el registro del paciente que le permite visualizar de forma directa y segura los valores obtenidos en su ficha de reporte de triaje. |
| Referral Voucher | Constancia emitida al paciente que indica su derivación y datos relevantes de atención hacia el área o especialidad asignada. |
| Patient Portal | Espacio de consulta en el que el paciente revisa de manera informativa el estado o los resultados asociados a su atención de triaje. |
| Triage Visit History | Registro cronológico de todas las evaluaciones de triaje previas realizadas a un mismo paciente dentro de la institución, incluyendo sus signos vitales anteriores y derivaciones previas. |
| Re-visit | Nueva atención de triaje de un paciente previamente registrado, en la cual se consulta su historial de visitas anteriores para comparar su evolución fisiológica y antecedentes de derivación. |
| Institutional Subscription | Acuerdo recurrente mediante el cual una institución médica contrata un plan de servicio, gestiona su vigencia, renovaciones, cambios de nivel o cancelaciones, y realiza sus pagos correspondientes. |

**Implementation example:**

During a triage shift, triage staff register a patient (or create an emergency profile when needed) and synchronize their vital signs from a connected measurement instrument, with manual contingency entry available if required. If a re-visit occurs, staff review the patient's triage visit history to compare previous vital signs and past referrals. Once a vital signs reading is confirmed against the MINSA standard, the system generates a priority classification and triggers an out-of-range alert if any value is anomalous. The attending physician reviews the reading, any classification modification or alert acknowledgment/resolution, and the referral suggestion before finalizing the specialty assignment into the corresponding area queue, generating the triage report sheet, referral voucher, and patient access QR code for consultation on the patient portal.