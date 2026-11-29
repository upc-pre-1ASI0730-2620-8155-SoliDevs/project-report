### 4.8. Database Design

El diseño de la base de datos es un pilar central en la construcción de Tri-Aid, debido a que la plataforma debe resguardar lecturas continuas de signos vitales, clasificaciones de triaje, incidentes y derivaciones con integridad referencial y trazabilidad temporal. El modelo relacional se implementó en SQL Server y se derivó directamente de los aggregates identificados en el Design-Level EventStorming: cada aggregate root corresponde a una tabla principal, los catálogos aseguran la validez de los estados y niveles, y las llaves foráneas materializan la comunicación entre Bounded Contexts a través del identificador del episodio de triaje (episode_id), que actúa como hilo conductor de la atención.

### 4.8.1. Database Diagrams

A continuación, se detalla el esquema relacional para cada *Bounded Context*. Se especifican las tablas principales, sus columnas, las restricciones aplicadas (primary keys, foreign keys y unique keys) y las relaciones entre los objetos que permiten la correcta persistencia de la información.

#### 1. Bounded Context: Identity and Access Management
Este diagrama define la persistencia de las cuentas de usuario, sus roles, estados y los tokens de recuperación de contraseña.

<div align="center"><img src="../assets/erd_diagrams/erd_iam.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `users` (más las tablas de otros contextos a las que se referencia: `institutions`).
* **Columnas principales:** `users`: `id`, `username`, `password_hash`, `email`, `role`, `unit`, `shift`, `institution`, `created_at`.
* **Constraints o Relaciones:** `users.institution` referencia `institutions.name` (identifica la institución propietaria de cada fila).

#### 2. Bounded Context: Patient Registration
Este diagrama estructura el registro de pacientes, incluidos los perfiles temporales de emergencia, y el episodio de triaje que inicia la atención.

<div align="center"><img src="../assets/erd_diagrams/erd_patient.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `patients`, `triage_episodes` (más las tablas de otros contextos a las que se referencia: `institutions`).
* **Columnas principales:** `patients`: `id`, `dni`, `temporary_code`, `created_at`, `updated_at`, `email`, `portal_password_hash`, `institution`; `triage_episodes`: `id`, `patient_id`, `created_at`, `updated_at`, `institution`.
* **Constraints o Relaciones:** `patients.institution` referencia `institutions.name` (identifica la institución propietaria de cada fila); `triage_episodes.patient_id` referencia `patients.id`.

#### 3. Bounded Context: Vital Signs Capture
Este diagrama define el almacenamiento de las lecturas de signos vitales, la vinculación de dispositivos y sus catálogos.

<div align="center"><img src="../assets/erd_diagrams/erd_vitals.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `devices`, `vital_signs_readings` (más las tablas de otros contextos a las que se referencia: `institutions`, `triage_episodes`).
* **Columnas principales:** `devices`: `id`, `serial_number`, `type`, `online`, `institution`; `vital_signs_readings`: `id`, `episode_id`, `device_id`, `captured_at`.
* **Constraints o Relaciones:** `devices.institution` referencia `institutions.name` (identifica la institución propietaria de cada fila); `vital_signs_readings.device_id` referencia `devices.id`; `vital_signs_readings.episode_id` referencia `triage_episodes.id`.

#### 4. Bounded Context: Triage Classification
Este diagrama persiste la clasificación de prioridad NT-042 de cada episodio, incluyendo la sugerencia del sistema y el override del personal.

<div align="center"><img src="../assets/erd_diagrams/erd_triage.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `triage_classifications` (más las tablas de otros contextos a las que se referencia: `triage_episodes`).
* **Columnas principales:** `triage_classifications`: `id`, `episode_id`, `confirmed_at`, `justification`, `institution`, `created_at`, `updated_at`.
* **Constraints o Relaciones:** `triage_classifications.episode_id` referencia `triage_episodes.id` (única: un registro por episodio).

#### 5. Bounded Context: Incident
Este diagrama modela la persistencia de los incidentes generados por valores fuera de rango, su ciclo de vida y su auditoría.

<div align="center"><img src="../assets/erd_diagrams/erd_incidents.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `incidents` (más las tablas de otros contextos a las que se referencia: `triage_episodes`).
* **Columnas principales:** `incidents`: `id`, `metric`, `reading_id`, `episode_id`, `level`, `status`, `raised_at`, `escalated_to`, `institution`.
* **Constraints o Relaciones:** `incidents.episode_id` referencia `triage_episodes.id`.

#### 6. Bounded Context: Specialty Assignment
Este diagrama define la persistencia de las derivaciones a especialidades, las colas por área y los comprobantes digitales.

<div align="center"><img src="../assets/erd_diagrams/erd_specialty.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `specialties`, `referrals`, `vouchers` (más las tablas de otros contextos a las que se referencia: `triage_episodes`).
* **Columnas principales:** `specialties`: `id`, `name`, `room`, `created_at`, `updated_at`; `referrals`: `id`, `episode_id`, `specialty_id`, `room`, `queue_position`, `state`, `change_reason`, `referred_at`, `institution`; `vouchers`: `id`, `referral_id`, `qr_code`, `channel`, `sent_at`, `institution`, `created_at`, `updated_at`.
* **Constraints o Relaciones:** `referrals.episode_id` referencia `triage_episodes.id` (única: un registro por episodio); `referrals.specialty_id` referencia `specialties.id`; `vouchers.referral_id` referencia `referrals.id`.

#### 7. Bounded Context: Subscription and Payment Management
Este diagrama define la persistencia del modelo comercial: instituciones cliente, catálogo de planes, suscripciones e historial de pagos.

<div align="center"><img src="../assets/erd_diagrams/erd_subscription.png" width ="100%"></div>

**Explicación del esquema:**
* **Tablas:** `institutions`, `plans`, `subscriptions`, `payments`.
* **Columnas principales:** `institutions`: `id`, `name`, `email`, `created_at`, `updated_at`; `plans`: `id`, `name`, `created_at`, `updated_at`; `subscriptions`: `id`, `institution`, `plan_id`, `billing_cycle`, `status`, `created_at`, `updated_at`; `payments`: `id`, `subscription_id`, `amount`, `status`, `paid_at`, `created_at`, `updated_at`.
* **Constraints o Relaciones:** `subscriptions.plan_id` referencia `plans.id`; `subscriptions.institution` referencia `institutions.name` (identifica la institución propietaria de cada fila); `payments.subscription_id` referencia `subscriptions.id`.