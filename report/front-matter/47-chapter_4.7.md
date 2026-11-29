### 4.7. Software Object-Oriented Design

El desarrollo estructural de nuestra plataforma se fundamenta en el paradigma orientado a objetos, diseñado en C# sobre ASP.NET Core 8 siguiendo los principios de Domain-Driven Design (DDD). Esta decisión nos permite segmentar los procesos en *Bounded Contexts* independientes, garantizando alta cohesión y bajo acoplamiento. Cada contexto se implementa con una arquitectura en capas (API, Application, Domain e Infrastructure), donde las entidades de dominio protegen sus invariantes, los servicios de aplicación orquestan los casos de uso y los repositorios abstraen la persistencia en SQL Server. El frontend en Vue.js 3 consume estos casos de uso a través de la API REST.

A continuación, se presentan los diagramas de clases UML de los Bounded Contexts identificados, junto con el diccionario de clases de dominio centrales de cada uno.

### 4.7.1. Class Diagrams

#### 1. Bounded Context: Identity and Access Management
Este contexto gestiona la autenticación del personal y de los pacientes, el bloqueo temporal por intentos fallidos y la recuperación de contraseña.

<div align="center">
  <img src="../assets/class_diagrams/class_iam.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Evento de dominio `UserRegisteredEvent`:** `- UserId UserId`, `- string Username`.
* **Clase `PatientSession` (Aggregate Root):**

* **Clase `Session` (Aggregate Root):**
    * *Atributos:* `- string Id`, `- int UserId`, `- string Username`, `- DateTime OpenedAt`

* **Clase `User` (Aggregate Root):**
    * *Atributos:* `- UserId Id`, `- string Username`, `- string PasswordHash`, `- string Password`, `- string Names`, `- string Surnames`, `- string Email`, `- string Role`, `- string Unit`, `- string Shift`, `- string Institution`, `- bool IsAdmin`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`
    * *Métodos:* `+ UpdateUsername(string username) : User`; `+ UpdatePasswordHash(string passwordHash) : User`; `+ SetPlainPassword(string password) : User`; `+ UpdateProfile(string names, string surnames, string email) : User`; `+ UpdateAssignment(string role, string unit, string shift) : User`; `+ JoinInstitution(string institution, string role) : User`

* **Value Object `UserId`:** `+ int(UserId id) : implicit operator`; `+ UserId(int value) : implicit operator`; `+ ToString() : string`.
* **Comando `CreateStaffCommand`:** `Username : string`, `Password : string`, `Names : string`, `Surnames : string`, `Email : string?`, `Role : string?`, `Unit : string?`, `Shift : string?`.
* **Comando `PatientSignInCommand`:** `Identifier : string`, `Password : string`.
* **Comando `RegisterInstitutionCommand`:** `Institution : string`, `Names : string`, `Surnames : string`, `Email : string?`, `Username : string`, `Password : string`, `PlanId : string?`, `CardNumber : string?`.
* **Comando `SignInCommand`:** `Username : string`, `Password : string`.
* **Comando `SignUpCommand`:** `Username : string`, `Password : string`.
* **Comando `UpdateUserCommand`:** `Id : int`, `Names : string?`, `Surnames : string?`, `Email : string?`, `Role : string?`, `Shift : string?`, `Unit : string?`, `Password : string?`.
* **Consulta `GetUserByIdQuery`:** `Id : int`.
* **Consulta `GetUserByUsernameQuery`:** `Username : string`.
* **Consulta `GetUsersByInstitutionQuery`:** `Institution : string`.
* **Errores tipados `IamErrors`:** `InvalidCredentials`, `UsernameAlreadyTaken`, `InstitutionAlreadyRegistered`, `UserNotFound`, `NotEnoughPermissions`, `SeatLimitReached`, `UserCreationFailed`.
* **Repositorio `ISessionRepository`:** `+ FindByIdAsync(string token) : Task<Session?>`; `+ AddAsync(Session session) : Task`; `+ Remove(Session session) : void`; `+ CompleteAsync() : Task`.
* **Repositorio `IUserRepository`:** `+ FindByUsernameAsync(string username) : Task<User?>`; `+ FindByUsernameAsNoTrackingAsync(string username) : Task<User?>`; `+ FindByIdAsNoTrackingAsync(UserId id) : Task<User?>`; `+ ExistsByUsernameAsync(string username) : Task<bool>`; `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<User>>`; `+ ExistsAdminByInstitutionAsync(string institution) : Task<bool>`; `+ CountByInstitutionAsync(string institution) : Task<int>`.
* **Repositorio `SessionRepository`:** `+ FindByIdAsync(string token) : Task<Session?>`; `+ AddAsync(Session session) : Task`; `+ Remove(Session session) : void`; `+ CompleteAsync() : Task`.
* **Repositorio `UserRepository`:** `+ FindByUsernameAsync(string username) : Task<User?>`; `+ FindByUsernameAsNoTrackingAsync(string username) : Task<User?>`; `+ FindByIdAsNoTrackingAsync(UserId id) : Task<User?>`; `+ ExistsByUsernameAsync(string username) : Task<bool>`; `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<User>>`; `+ ExistsAdminByInstitutionAsync(string institution) : Task<bool>`; `+ CountByInstitutionAsync(string institution) : Task<int>`; `+ AddAsync(User entity) : Task`; `+ FindByIdAsync(int id) : Task<User?>`; `+ Update(User entity) : void`; `+ Remove(User entity) : void`; `+ ListAsync() : Task<IEnumerable<User>>`.
* **Servicio de dominio `IPasswordHasher`:** `+ HashPassword(string password) : string`; `+ VerifyPassword(string password, string passwordHash) : bool`.
* **Enum `IamError`:** `None`, `UserNotFound`, `UsernameAlreadyTaken`, `InstitutionAlreadyRegistered`, `InvalidCredentials`, `NotEnoughPermissions`, `SeatLimitReached`, `OperationCancelled`, `DatabaseError`, `InternalServerError`, `ExternalServiceError`.

**Capa de Aplicación:**
* **`IHashingService`:** `+ HashPassword(string password) : string`; `+ VerifyPassword(string password, string passwordHash) : bool`.
* **`IPatientDirectory`:** `+ FindAllAsync(string identifier) : Task<IReadOnlyList<PatientCredentials>>`.
* **`IPatientSignInService`:** `+ Handle(PatientSignInCommand command) : >>`.
* **`ITokenService`:** `+ GenerateToken(User user) : string`; `+ ValidateToken(string token) : int?`; `+ GeneratePatientToken(PatientSession session) : string`; `+ ValidatePatientToken(string token) : PatientSession?`.
* **`IUserCommandService`:** `+ Handle(SignInCommand command) : >>`; `+ Handle(SignUpCommand command) : Task<Result<User>>`; `+ Handle(RegisterInstitutionCommand command) : >>`; `+ Handle(int callerId, CreateStaffCommand command) : Task<Result<User>>`; `+ Handle(CreateStaffCommand command, string institution) : Task<Result<User>>`; `+ Handle(int callerId, UpdateUserCommand command) : Ta.
* **`IUserQueryService`:** `+ Handle(GetUserByIdQuery query) : Task<User?>`; `+ Handle(GetAllUsersQuery query) : Task<IEnumerable<User>>`; `+ Handle(GetUserByUsernameQuery query) : Task<User?>`; `+ Handle(GetUsersByInstitutionQuery query) : Task<IEnumerable<User>>`.
* **`PatientSignInService`:**.
* **`UserCommandService`:** `+ Handle(SignUpCommand command) : Task<Result<User>>`; `+ Handle(int callerId, CreateStaffCommand command) : Task<Result<User>>`; `+ Handle(CreateStaffCommand command, string institution) : Task<Result<User>>`; `+ Handle(int callerId, UpdateUserCommand command) : Task<Result<User>>`; `+ Handle(UpdateUserCommand command) : Task<Result<User>>`.
* **`UserQueryService`:** `+ Handle(GetUserByIdQuery query) : Task<User?>`; `+ Handle(GetAllUsersQuery query) : Task<IEnumerable<User>>`; `+ Handle(GetUserByUsernameQuery query) : Task<User?>`; `+ Handle(GetUsersByInstitutionQuery query) : Task<IEnumerable<User>>`.

**Capa de Interfaz:**
* **`AuthenticationController`:** `POST login`, `POST register`, `POST logout`, `GET me`.
* **`PatientAuthenticationController`:** `POST login`, `GET me`.
* **`SessionsController`:** `GET `, `POST `, `DELETE {id:int}`.
* **`UsersController`:** `GET `, `GET {id:int}`, `POST `, `PUT {id:int}`.

**Capa de Infraestructura:**
* **`BCryptHashingService`**: implementación de infraestructura.
* **`HashingService`**: implementación de infraestructura.
* **`TokenService`**: implementación de infraestructura.
* **`AllowAnonymousAttribute`**: implementación de infraestructura.
* **`AuthorizeAttribute`**: implementación de infraestructura.
* **`AuthorizePatientAttribute`**: implementación de infraestructura.
* **`RequestAuthorizationMiddleware`**: implementación de infraestructura.
* **`TokenSettings`**: implementación de infraestructura.

#### 2. Bounded Context: Patient Registration
Este contexto gestiona la búsqueda por DNI, el registro de pacientes, los perfiles temporales de emergencia y la regularización de identidad.

<div align="center">
  <img src="../assets/class_diagrams/class_patient_registration.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Evento de dominio `PatientRegisteredEvent`:** `- int PatientId`, `- DateTime OccurredAt`.
* **Clase `Patient` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string? Dni`, `- string FirstName`, `- string LastName`, `- DateOnly BirthDate`, `- Sex Sex`, `- string? Phone`, `- string? Address`, `- bool IsTemporary`, `- string? TemporaryCode`, `- string? Email`, `- string Institution`, `- string? PortalPasswordHash`, `- bool PortalEnabled`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`
    * *Métodos:* `+ AssignInstitution(string? institution) : void`; `+ RegularizeIdentity(string dni) : void`; `+ EnablePortal(string? email) : void`; `+ SetPortalPasswordHash(string passwordHash) : void`; `+ UpdateEmail(string? email) : void`; `+ UpdateContactData(string? phone, string? address) : void`

* **Clase `TriageEpisode` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- int PatientId`, `- DateTime ArrivalTime`, `- EEpisodeState State`, `- string? Vitals`, `- string Institution`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`
    * *Métodos:* `+ AssignInstitution(string? institution) : void`; `+ IsOpen() : bool`; `+ StartTriage() : void`; `+ UpdateVitals(string vitalsJson) : TriageEpisode`; `+ MarkAttended() : void`; `+ MarkReferred() : void`

* **Enum `EEpisodeState`:** `Waiting`, `InTriage`, `Attended`, `Referred`.
* **Enum `EPatientRegistrationErrorType`:** `NotFound`, `Conflict`, `Validation`.
* **Value Object `PatientRegistrationError`:** `- EPatientRegistrationErrorType Type`, `- string Message`.
* **Enum `Sex`:** `Male`, `Female`.
* **Comando `CreatePatientCommand`:** `Dni : string`, `FirstName : string`, `LastName : string`, `BirthDate : DateOnly`, `Sex : Sex`, `Phone : string?`, `Address : string?`.
* **Comando `CreateTemporaryProfileCommand`:** `FirstName : string`, `LastName : string`, `BirthDate : DateOnly`, `Sex : Sex`.
* **Comando `EnablePatientPortalCommand`:** `Email : string?`.
* **Comando `OpenTriageEpisodeCommand`:** `PatientId : int`.
* **Comando `RegularizeIdentityCommand`:** `Dni : string`.
* **Comando `UpdateContactCommand`:** `Phone : string?`, `Address : string?`.
* **Repositorio `IPatientRepository`:** `+ GetByDniAsync(string dni, string institution) : Task<Patient?>`; `+ GetByTemporaryCodeAsync(string code) : Task<Patient?>`; `+ ListByIdentifierAsync(string identifier) : Task<IReadOnlyList<Patient>>`.
* **Repositorio `ITriageEpisodeRepository`:** `+ FindByPatientIdAsync(int patientId) : Task<IEnumerable<TriageEpisode>>`; `+ ExistsOpenByPatientIdAsync(int patientId) : Task<bool>`.
* **Repositorio `PatientRepository`:** `+ GetByDniAsync(string dni, string institution) : Task<Patient?>`; `+ GetByTemporaryCodeAsync(string code) : Task<Patient?>`; `+ ListByIdentifierAsync(string identifier) : Task<IReadOnlyList<Patient>>`.
* **Repositorio `TriageEpisodeRepository`:** `+ FindByPatientIdAsync(int patientId) : Task<IEnumerable<TriageEpisode>>`; `+ ExistsOpenByPatientIdAsync(int patientId) : Task<bool>`.
* **Servicio de dominio `IPatientRegistrationService`:** `+ FindByDniAsync(string dni, string institution) : Task<Patient?>`; `+ RegisterAsync(CreatePatientCommand command) : , PatientRegistrationError>>`; `+ CreateTemporaryProfileAsync(CreateTemporaryProfileCommand command) : Task<Result<Patient, PatientRegistrationError>>`; `+ RegularizeIdentityAsync(int patientId, RegularizeIdentityCommand command) : Task<Result<Patient, PatientRegistrationError>>`; `+ UpdateContactDataAsync(int patientId, UpdateContactCommand command) : Task<Result<Patient, PatientRegistrationError>>`; `+ EnablePortalAsync(int patientId, EnablePatientPortalCommand command) : , PatientRegistrationError>>`.
* **Servicio de dominio `IPortalCodeHasher`:** `+ Hash(string code) : string`.
* **Servicio de dominio `ITriageEpisodeService`:** `+ OpenAsync(OpenTriageEpisodeCommand command) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ StartTriageAsync(int episodeId) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ MarkAttendedAsync(int episodeId) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ MarkReferredAsync(int episodeId) : Task<Result<TriageEpisode, PatientRegistrationError>>`.

**Capa de Aplicación:**
* **`IClassificationLookup`:** `+ FindByEpisodeAsync(string episodeId) : Task<ClassificationSummary?>`.
* **`IPortalOverviewService`:** `+ BuildAsync(int patientId) : Task<PortalOverview?>`; `+ QueueAsync(int patientId) : >`.
* **`IReferralCloser`:** `+ CloseAsync(int episodeId) : Task<bool>`.
* **`IReferralLookup`:** `+ FindByEpisodeAsync(string episodeId) : Task<ReferralSummary?>`; `+ ListWaitingAsync(int specialtyId, string institution) : Task<IReadOnlyList<WaitingReferral>>`.
* **`PatientRegistrationService`:** `+ FindByDniAsync(string dni, string institution) : Task<Patient?>`; `+ CreateTemporaryProfileAsync(CreateTemporaryProfileCommand command) : Task<Result<Patient, PatientRegistrationError>>`; `+ RegularizeIdentityAsync(int patientId, RegularizeIdentityCommand command) : Task<Result<Patient, PatientRegistrationError>>`; `+ UpdateContactDataAsync(int patientId,.
* **`PortalOverviewService`:** `+ BuildAsync(int patientId) : Task<PortalOverview?>`.
* **`TriageEpisodeService`:** `+ OpenAsync(OpenTriageEpisodeCommand command) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ StartTriageAsync(int episodeId) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ MarkAttendedAsync(int episodeId) : Task<Result<TriageEpisode, PatientRegistrationError>>`; `+ MarkReferredAsync(int episodeId) : Task<Result<TriageEpisode, Pat.

**Capa de Interfaz:**
* **`PatientPortalController`:** `GET overview`, `GET queue`.
* **`PatientsController`:** `GET `, `GET {patientId:int}`, `GET dni/{dni}`, `POST `, `POST temporary`, `PUT {patientId:int}/identity`, `PUT {patientId:int}/contact`, `POST {patientId:int}/portal`.
* **`TriageEpisodesController`:** `GET `, `GET {episodeId:int}`, `GET patient/{patientId:int}`, `POST `, `PUT {episodeId:int}`, `PUT {episodeId:int}/start-triage`, `PUT {episodeId:int}/attended`, `PUT {episodeId:int}/referred`.

**Capa de Infraestructura:**
* **`BCryptPortalCodeHasher`**: implementación de infraestructura.

#### 3. Bounded Context: Vital Signs Capture
Este contexto gestiona la vinculación de dispositivos, la ingesta de lecturas automáticas de los dispositivos IoT, el ingreso manual de contingencia y la confirmación o rechazo de lecturas.

<div align="center">
  <img src="../assets/class_diagrams/class_vital_signs.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Clase `Device` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string? SerialNumber`, `- EDeviceType Type`, `- string Model`, `- bool IsActive`, `- DateTime RegisteredAt`, `- bool Online`, `- DateTime? LastUse`, `- string? LinkedEpisodeId`, `- DateTime? LinkedAt`, `- string Institution`
    * *Métodos:* `+ UpdateDetails(string? serialNumber, EDeviceType type, string model) : void`; `+ Update(UpdateDeviceCommand command) : void`; `+ Deactivate() : void`; `+ Activate() : void`; `+ SetOnline(bool online) : void`; `+ RegisterUse(DateTime? lastUse) : void`; `+ LinkToEpisode(string episodeId, = null) : void`; `+ ReleaseFromEpisode() : void`; `+ AssignInstitution(string? institution) : void`

* **Clase `VitalSignsReading` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- int EpisodeId`, `- int DeviceId`, `- EDeviceType DeviceType`, `- DateTime CapturedAt`, `- int HeartRate`, `- int OxygenSaturation`, `- int SystolicBloodPressure`, `- int DiastolicBloodPressure`, `- decimal Temperature`, `- decimal? BloodGlucose`

* **Enum `EDeviceType`:** `PulseOximeter`, `BloodPressureMonitor`, `Thermometer`, `Glucometer`, `HeartRateMonitor`.
* **Comando `CreateDeviceCommand`:** `SerialNumber : string?`, `Type : EDeviceType`, `Model : string`, `Online : bool`, `LastUse : DateTime?`, `Institution : string?`.
* **Comando `UpdateDeviceCommand`:** `DeviceId : int`, `SerialNumber : string?`, `Type : EDeviceType`, `Model : string`, `Online : bool`, `LinkedEpisodeId : string?`, `LinkedAt : DateTime?`, `LastUse : DateTime?`, `Institution : string?`.
* **Repositorio `DeviceRepository`:** `+ FindByIdAsync(int id) : Task<Device?>`; `+ FindBySerialNumberAsync(string serialNumber) : Task<Device?>`; `+ ListAsync() : Task<IEnumerable<Device>>`; `+ AddAsync(Device device) : Task`; `+ Update(Device device) : void`; `+ Remove(Device device) : void`.
* **Repositorio `IDeviceRepository`:** `+ FindByIdAsync(int id) : Task<Device?>`; `+ FindBySerialNumberAsync(string serialNumber) : Task<Device?>`; `+ ListAsync() : Task<IEnumerable<Device>>`; `+ AddAsync(Device device) : Task`; `+ Update(Device device) : void`; `+ Remove(Device device) : void`.
* **Repositorio `IVitalSignsReadingRepository`:** `+ FindByIdAsync(int id) : Task<VitalSignsReading?>`; `+ ListByEpisodeIdAsync(int episodeId) : Task<IEnumerable<VitalSignsReading>>`; `+ ListAsync() : Task<IEnumerable<VitalSignsReading>>`; `+ AddAsync(VitalSignsReading reading) : Task`.
* **Repositorio `VitalSignsReadingRepository`:** `+ FindByIdAsync(int id) : Task<VitalSignsReading?>`; `+ ListByEpisodeIdAsync(int episodeId) : Task<IEnumerable<VitalSignsReading>>`; `+ ListAsync() : Task<IEnumerable<VitalSignsReading>>`; `+ AddAsync(VitalSignsReading reading) : Task`.

**Capa de Aplicación:**


**Capa de Interfaz:**
* **`DevicesController`:** `POST `, `GET {id:int}`, `GET `, `PUT {id:int}`, `DELETE {id:int}`.
* **`VitalSignsReadingsController`:** `POST `, `GET {id:int}`, `GET `.

**Capa de Infraestructura:**
* **`DeviceConfiguration`**: implementación de infraestructura.
* **`VitalSignsReadingConfiguration`**: implementación de infraestructura.

#### 4. Bounded Context: Triage Classification
Este contexto gestiona la clasificación asistida de prioridad según la guía NT-042, con aprobación, override justificado y confirmación.

<div align="center">
  <img src="../assets/class_diagrams/class_triage_classification.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Evento de dominio `ClassificationConfirmedEvent`:** `- int ClassificationId`, `- string EpisodeId`, `- ETriageLevel FinalLevel`.
* **Evento de dominio `ClassificationModifiedEvent`:** `- int ClassificationId`, `- string EpisodeId`, `- ETriageLevel NewLevel`, `- string Justification`.
* **Clase `Classification` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string EpisodeId`, `- ETriageLevel SuggestedLevel`, `- ETriageLevel FinalLevel`, `- EClassificationState State`, `- DateTime SuggestedAt`, `- DateTime? ConfirmedAt`, `- string? Justification`, `- string? MissingMetrics`, `- string? OverriddenBy`, `- string Institution`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`, `- List<object> DomainEvents`
    * *Métodos:* `+ IsDecided() : bool`; `+ Confirm() : void`; `+ ApplyRecord(ETriageLevel suggestedLevel, ETriageLevel finalLevel, EClassificationState state, DateTime? confirmedAt, string? justification, string? overriddenBy, string institution) : Classification`; `+ Modify(ETriageLevel newLevel, string justification) : void`

* **Value Object `ClassificationError`:** `- EClassificationError Type`, `- string Message`.
* **Enum `EClassificationError`:** `NotFound`, `Conflict`, `Validation`.
* **Enum `EClassificationState`:** `Suggested`, `Confirmed`, `Modified`, `Assigned`.
* **Enum `ETriageLevel`:** `Resuscitation`, `Emergency`, `Urgent`, `LessUrgent`, `NoUrgency`.
* **Value Object `VitalSignsSummary`:** `- decimal? Pas`, `- decimal? Pad`.
* **Comando `ConfirmClassificationCommand`:** `ClassificationId : int`.
* **Comando `ModifyClassificationCommand`:** `ClassificationId : int`, `NewLevel : ETriageLevel`, `Justification : string`.
* **Comando `SuggestClassificationCommand`:** `EpisodeId : string`, `SuggestedLevel : ETriageLevel`, `MissingMetrics : string[]`.
* **Consulta `GetAllClassificationsQuery`:** `ClinicId : int`.
* **Consulta `GetClassificationByEpisodeQuery`:** `EpisodeId : string`.
* **Repositorio `ClassificationRepository`:** `+ FindByEpisodeIdAsync(string episodeId) : Task<Classification?>`; `+ FindByClinicIdAsync(int clinicId) : Task<IEnumerable<Classification>>`.
* **Repositorio `IClassificationRepository`:** `+ FindByEpisodeIdAsync(string episodeId) : Task<Classification?>`; `+ FindByClinicIdAsync(int clinicId) : Task<IEnumerable<Classification>>`.
* **Servicio de dominio `ClassificationResult`:** .
* **Servicio de dominio `IClassificationService`:** `+ SuggestAsync(string episodeId, VitalSignsSummary summary) : Task<Result<Classification, ClassificationError>>`; `+ ConfirmAsync(int classificationId) : Task<Result<Classification, ClassificationError>>`; `+ ModifyAsync(int classificationId, ETriageLevel newLevel, string justification) : Task<Result<Classification, ClassificationError>>`; `+ GetByEpisodeAsync(string episodeId) : Task<Result<Classification, ClassificationError>>`; `+ ListByClinicAsync(int clinicId) : Task<IEnumerable<Classification>>`.
* **Servicio de dominio `NT158Engine`:** `+ Summarize(IReadOnlyDictionary<string, string> readings) : VitalSignsSummary`; `+ Evaluate(VitalSignsSummary summary) : ClassificationResult`.

**Capa de Aplicación:**
* **`ClassificationCommandService`:** `+ SuggestAsync(string episodeId, VitalSignsSummary summary) : Task<Result<Classification, ClassificationError>>`; `+ ConfirmAsync(int classificationId) : Task<Result<Classification, ClassificationError>>`; `+ ModifyAsync(int classificationId, ETriageLevel newLevel, string justification) : Task<Result<Classification, ClassificationError>>`; `+ GetByEpisodeAs.
* **`ClassificationQueryService`:** `+ GetByEpisodeAsync(string episodeId) : Task<Classification?>`; `+ ListByClinicAsync(int clinicId) : Task<IEnumerable<Classification>>`.

**Capa de Interfaz:**
* **`ClassificationsController`:** `POST episode/{episodeId}`, `POST {classificationId:int}/confirm`, `POST {classificationId:int}/modify`, `GET episode/{episodeId}`, `GET `, `POST `, `PUT {id:int}`.

**Capa de Infraestructura:**


#### 5. Bounded Context: Incidents
Este contexto registra los incidentes clínicos generados por valores fuera de rango o condiciones de triaje, y gestiona su ciclo de vida: reconocimiento, escalamiento a la sala de Trauma Shock, resolución y auditoría. Sustituye al antiguo contexto Alerting y se sirve bajo `/api/v1/incidents`.

<div align="center">
  <img src="../assets/class_diagrams/class_incidents.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Clase `Incident` (Aggregate Root):** Incidente clínico de un episodio: una métrica medida fuera de su rango seguro o una condición de triaje que exige atención.
    * *Atributos:* `- IncidentId Id`, `- ClinicId ClinicId`, `- int ReadingId`, `- int EpisodeId`, `- EIncidentLevel Level`, `- IncidentMetric Metric`, `- IncidentStatus Status`, `- DateTime RaisedAt`, `- string? EscalatedTo`, `- DateTime? EscalatedAt`, `- DateTime? AcknowledgedAt`, `- string? Priority`, `- string Institution`, `- string? PatientName`, `- string? Dni`
    * *Métodos:* `+ Acknowledge() : void`, `+ Escalate(destination : string = "Trauma Shock") : void`, `+ Resolve() : void`
* **Record `IncidentMetric`:** Signo monitoreado, valor medido y rango seguro, almacenados con claves neutras (`SignName`, `MeasuredValue`, `SafeRange`) y traducidos al mostrarse.
* **Record `IncidentId` / `ClinicId`:** Identificadores fuertemente tipados del incidente y de la institución (aislamiento por inquilino).
* **Enum `EIncidentStatus`:** Ciclo de vida (`Active`, `Acknowledged`, `Escalated`, `Resolved`).
* **Enum `EIncidentLevel`:** Gravedad (`Warning`, `Critical`).
* **Record `IncidentsError`:** Errores tipados del contexto (`IncidentNotFound`, `InvalidIncidentData`, `InvalidStateTransition`, `UnauthorizedClinicAccess`, `OperationCancelled`, `DatabaseError`, `InternalServerError`).
* **Evento de dominio `IncidentCreatedEvent`:** Se emite al registrar un incidente con el identificador, el episodio y el nivel.
* **Repositorio `IIncidentRepository` / `IncidentRepository`:** Persistencia con EF Core; las consultas se filtran por la institución de la sesión.

**Capa de Aplicación:**
* **`IIncidentCommandService` / `IncidentCommandService`:** Maneja `CreateIncidentCommand`, `UpdateIncidentCommand`, `AcknowledgeIncidentCommand` y `EscalateIncidentCommand` devolviendo `Result<Incident>`; una transición inválida se reporta como conflicto (`409`).
* **`IIncidentQueryService` / `IncidentQueryService`:** Resuelve `GetActiveIncidentsQuery`, `ListAllIncidentsQuery` y `GetIncidentByIdQuery`.

**Capa de Interfaz:**
* **`IncidentsController`:** `GET /api/v1/incidents`, `GET /api/v1/incidents/{id}`, `POST /api/v1/incidents`, `PUT /api/v1/incidents/{id}`, documentados con `EndpointSummary` y `ProducesResponseType`.

**Capa de Infraestructura:**
* **`IncidentRepository`:** implementación de EF Core.
* **`IncidentsSchema`:** al arrancar, renombra la tabla legada `alert` a `incidents`, añade las columnas de auditoría y respalda los datos existentes.

#### 6. Bounded Context: Specialty Assignment
Este contexto gestiona la sugerencia de especialidad, la derivación con colas por área, las reasignaciones justificadas y la emisión de comprobantes.

<div align="center">
  <img src="../assets/class_diagrams/class_specialty_assignment.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Evento de dominio `ReferralCreatedEvent`:** `- int ReferralId`, `- string EpisodeId`, `- int SpecialtyId`, `- string Room`, `- int QueuePosition`.
* **Evento de dominio `ReferralReassignedEvent`:** `- int ReferralId`, `- string EpisodeId`, `- int NewSpecialtyId`, `- string Room`, `- string Reason`.
* **Clase `Referral` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string EpisodeId`, `- int SpecialtyId`, `- string Room`, `- int QueuePosition`, `- string State`, `- string? ChangeReason`, `- DateTime ReferredAt`, `- string? Symptom`, `- string Institution`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`, `- List<object> DomainEvents`
    * *Métodos:* `+ Reassign(int newSpecialtyId, string room, int queuePosition, string reason) : void`; `+ MarkAttended() : void`; `+ IsWaiting() : bool`; `+ AttachContext(string? symptom, string institution, string? state, DateTime? referredAt) : Referral`; `+ ApplyRecordUpdate(int specialtyId, string room, int queuePosition, string? state, string? changeReason) : Referral`

* **Clase `Specialty` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string Key`, `- string Name`, `- string Room`, `- bool Active`, `- int? MinAge`, `- int? MaxAge`, `- string? RequiredSex`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`
    * *Métodos:* `+ Admits(int? age, string? sex) : bool`

* **Clase `Voucher` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- int ReferralId`, `- string QrCode`, `- string Channel`, `- DateTime? SentAt`, `- string Institution`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`

* **Comando `ReassignReferralCommand`:** `ReferralId : int`, `NewSpecialtyId : int`, `Reason : string`.
* **Comando `ReferEpisodeCommand`:** `EpisodeId : string`, `SpecialtyId : int`.
* **Consulta `GetAllSpecialtiesQuery`:** .
* **Consulta `GetReferralByEpisodeQuery`:** `EpisodeId : string`.
* **Consulta `SuggestSpecialtyQuery`:** `EpisodeId : string`, `Symptom : string`, `TriageLevel : int?`, `PatientAge : int?`, `PatientSex : string?`.
* **Repositorio `IReferralRepository`:** `+ FindByEpisodeIdAsync(string episodeId) : Task<Referral?>`; `+ CountWaitingBySpecialtyAsync(int specialtyId, = null) : Task<int>`.
* **Repositorio `ISpecialtyRepository`:** `+ FindByKeyAsync(string key) : Task<Specialty?>`.
* **Repositorio `IVoucherRepository`:** contrato de persistencia.
* **Repositorio `ReferralRepository`:** `+ FindByEpisodeIdAsync(string episodeId) : Task<Referral?>`; `+ CountWaitingBySpecialtyAsync(int specialtyId, = null) : Task<int>`.
* **Repositorio `SpecialtyRepository`:** `+ FindByKeyAsync(string key) : Task<Specialty?>`.
* **Repositorio `VoucherRepository`:** contrato de persistencia.
* **Enum `ESpecialtyError`:** `NotFound`, `Conflict`, `Validation`.
* **Servicio de dominio `ISpecialtyAssignmentService`:** `+ SuggestAsync(SuggestSpecialtyQuery query) : Task<Result<SpecialtySuggestionResult, SpecialtyError>>`; `+ ReferAsync(ReferEpisodeCommand command, string symptom) : Task<Result<Referral, SpecialtyError>>`; `+ ReassignAsync(ReassignReferralCommand command) : Task<Result<Referral, SpecialtyError>>`; `+ GetByEpisodeAsync(string episodeId) : Task<Result<Referral, SpecialtyError>>`; `+ ListSpecialtiesAsync(= false) : Task<IEnumerable<Specialty>>`.
* **Errores tipados `SpecialtyError`:** `Type`, `Message`.
* **Servicio de dominio `SpecialtyRules`:** `+ Suggest(string symptom, int? triageLevel) : SpecialtySuggestion`.
* **Servicio de dominio `SpecialtySuggestion`:** .
* **Servicio de dominio `SpecialtySuggestionResult`:** .

**Capa de Aplicación:**
* **`IAdmissionLookup`:** `+ FindByEpisodeAsync(int episodeId) : Task<AdmissionSummary?>`; `+ AttachEmailAsync(int patientId, string email) : Task`.
* **`ITriageLookup`:** `+ FindByEpisodeAsync(string episodeId) : Task<TriageSummary?>`.
* **`SpecialtyAssignmentService`:** `+ SuggestAsync(SuggestSpecialtyQuery query) : Task<Result<SpecialtySuggestionResult, SpecialtyError>>`; `+ ReferAsync(ReferEpisodeCommand command, string symptom) : Task<Result<Referral, SpecialtyError>>`; `+ ReassignAsync(ReassignReferralCommand command) : Task<Result<Referral, SpecialtyError>>`; `+ GetByEpisodeAsync(string episodeId) : Task<Result<Referra.

**Capa de Interfaz:**
* **`SpecialtyAssignmentController`:** `GET specialties`, `POST suggest`, `POST episode/{episodeId}/refer`, `POST referrals/{referralId:int}/reassign`, `GET episode/{episodeId}/referral`, `GET referrals`, `POST referrals`, `PUT referrals/{id:int}`.
* **`SymptomsController`:** `GET `.
* **`VouchersController`:** `POST referral/{referralId:int}/issue`, `GET verify/{code}`, `GET `, `POST `, `PUT {id:int}`, `POST referral/{referralId:int}/email`.

**Capa de Infraestructura:**
* **`SpecialtyCatalogSeed`**: implementación de infraestructura.

#### 7. Bounded Context: Subscription and Payment Management
Este contexto gestiona el ciclo de vida comercial de la plataforma: catálogo de planes, contratación, procesamiento de pagos mediante Stripe, renovaciones y cancelaciones de la suscripción institucional.

<div align="center">
  <img src="../assets/class_diagrams/class_subscription.png" width ="100%">
</div>

**Diccionario de Clases de Dominio:**
* **Clase `Payment` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string SubscriptionId`, `- decimal Amount`, `- string Currency`, `- string Status`, `- string Method`, `- DateTime PaidAt`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`

* **Clase `Plan` (Aggregate Root):**
    * *Atributos:* `- string Id`, `- string Name`, `- string For`, `- decimal MonthlyPrice`, `- decimal AnnualPrice`, `- int MaxUsers`, `- List<string> Features`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`

* **Clase `Subscription` (Aggregate Root):**
    * *Atributos:* `- string Id`, `- string Institution`, `- string PlanId`, `- string BillingCycle`, `- string Status`, `- DateTime? StartedAt`, `- DateTime? TrialEndsAt`, `- string RenewalDate`, `- int GraceDays`, `- string PaymentMethod`, `- List<Payment> Payments`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`

* **Repositorio `IInstitutionRepository`:** `+ FindByNameAsync(string name) : Task<Institution?>`; `+ ExistsByRucAsync(string ruc) : Task<bool>`; `+ CompleteAsync() : Task`.
* **Repositorio `ISubscriptionRepository`:** `+ FindByIdAsync(string id) : Task<SubscriptionEntity?>`; `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<SubscriptionEntity>>`; `+ ListAsync() : Task<IEnumerable<SubscriptionEntity>>`; `+ AddAsync(SubscriptionEntity subscription) : Task`; `+ CompleteAsync() : Task`.
* **Repositorio `InstitutionRepository`:** `+ FindByNameAsync(string name) : Task<Institution?>`; `+ ExistsByRucAsync(string ruc) : Task<bool>`; `+ CompleteAsync() : Task`.
* **Repositorio `PlanRepository`:** `+ ListAsync() : Task<List<Plan>>`; `+ FindByIdAsync(string id) : Task<Plan?>`; `+ AddAsync(Plan plan) : Task`; `+ CompleteAsync() : Task`.
* **Repositorio `SubscriptionRepository`:** `+ FindByIdAsync(string id) : Task<SubscriptionEntity?>`; `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<SubscriptionEntity>>`; `+ ListAsync() : Task<IEnumerable<SubscriptionEntity>>`; `+ AddAsync(SubscriptionEntity subscription) : Task`; `+ CompleteAsync() : Task`.
* **Servicio de dominio `ChargeResult`:** .
* **Servicio de dominio `GatewayResult`:** .
* **Servicio de dominio `IPaymentGateway`:** `+ Charge(decimal amount, string method) : GatewayResult`.
* **Servicio de dominio `ISubscriptionCommandService`:** `+ StartTrialAsync(string institution, string planId, string cardNumber) : Task<TrialResult>`; `+ CreateAsync(SubscriptionEntity subscription) : Task<SubscriptionEntity>`; `+ RenewAsync(string subscriptionId, string method) : Task<ChargeResult>`; `+ AutoChargeAsync(string subscriptionId) : Task<ChargeResult>`.
* **Servicio de dominio `ISubscriptionQueryService`:** `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<SubscriptionEntity>>`; `+ FindByIdAsync(string id) : Task<SubscriptionEntity?>`; `+ FindCurrentPlanAsync(string institution) : Task<Plan?>`; `+ ListPlansAsync() : Task<IEnumerable<Plan>>`.
* **Servicio de dominio `TrialResult`:** .
* **Clase `Institution` (Aggregate Root):**
    * *Atributos:* `- int Id`, `- string Name`, `- string Ruc`, `- string Address`, `- string Phone`, `- string Email`, `- bool Active`, `- DateTime? CreatedAt`, `- DateTime? UpdatedAt`


**Capa de Aplicación:**
* **`SubscriptionCommandService`:** `+ StartTrialAsync(string institution, string planId, string cardNumber) : Task<TrialResult>`; `+ CreateAsync(SubscriptionEntity subscription) : Task<SubscriptionEntity>`; `+ RenewAsync(string subscriptionId, string method) : Task<ChargeResult>`; `+ AutoChargeAsync(string subscriptionId) : Task<ChargeResult>`.
* **`SubscriptionQueryService`:** `+ ListByInstitutionAsync(string institution) : Task<IEnumerable<SubscriptionEntity>>`; `+ FindByIdAsync(string id) : Task<SubscriptionEntity?>`; `+ FindCurrentPlanAsync(string institution) : Task<Plan?>`; `+ ListPlansAsync() : Task<IEnumerable<Plan>>`.

**Capa de Interfaz:**
* **`InstitutionsController`:** `GET `, `GET {id:int}`, `POST `.
* **`PlansController`:** `GET `.
* **`SubscriptionsController`:** `GET `, `POST `, `PUT {id}`, `POST {id}/renew`, `POST {id}/auto-charge`.

**Capa de Infraestructura:**
* **`SimulatedPaymentGateway`**: implementación de infraestructura.

