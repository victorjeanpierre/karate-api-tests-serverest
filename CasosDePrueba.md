Casos de Prueba Automatizados - ServeRest API Usuarios
Este documento detalla los escenarios de prueba automatizados mediante Karate DSL, organizados según la estructura real del proyecto.
1. Módulo: Crear Usuario (POST)
   USR-001: Crear usuario exitosamente (Happy Path)
   Archivo: create-user-happy.feature
   Descripción: Validar el registro de un nuevo usuario con datos válidos.
   Validación clave: Status 201 y esquema de respuesta { "message": "...", "_id": "..." }.
   USR-001-NEG: No permitir email duplicado
   Archivo: create-user-negative.feature
   Descripción: Validar que el sistema bloquea el registro si el email ya existe.
   Validación clave: Status 400 y mensaje "Este email já está sendo usado".
2. Módulo: Obtener Usuarios (GET)
   USR-002: Obtener usuario por ID
   Archivo: get-user-by-id.feature
   Descripción: Verificar la recuperación de datos de un usuario específico tras su creación.
   Validación clave: Status 200 y coincidencia de datos (ID y Email) entre la creación y la consulta.
   USR-005: Obtener lista completa de usuarios
   Archivo: get-users.feature
   Descripción: Validar que el endpoint retorna la lista global de usuarios registrados.
   Validación clave: Status 200 y presencia de campos usuarios (Array) y quantidade (Number).
3. Módulo: Actualizar Usuario (PUT)
   USR-003: Actualizar usuario exitosamente
   Archivo: update-user-happy.feature
   Descripción: Modificar la información (nombre/email) de un usuario existente.
   Validación clave: Status 200 y mensaje "Registro alterado com sucesso".
   USR-003-NEG: Conflicto de email en actualización
   Archivo: update-user-negative.feature
   Descripción: Validar que no se puede actualizar un usuario usando un email que ya pertenece a otra cuenta.
   Validación clave: Status 400 y mensaje de error por duplicidad.
4. Módulo: Eliminar Usuario (DELETE)
   USR-004: Eliminar usuario sin restricciones
   Archivo: delete-user-happy.feature
   Descripción: Eliminar un usuario que no tiene carritos asociados.
   Validación clave: Status 200 y mensaje "Registro excluído com sucesso".
   USR-004-NEG: Bloqueo de eliminación con carrito activo
   Archivo: delete-user-negative.feature
   Descripción: Validar que la API impide borrar un usuario si este tiene un carrito de compras pendiente.
   Requisito: Implementa flujo de Login previo para obtener authToken y crear el carrito.
   Validación clave: Status 400 y respuesta que contiene el mensaje de restricción.
   Notas Técnicas de Implementación
   Generación de Datos: Se utiliza la librería helpers.js para asegurar que cada ejecución utilice emails y nombres únicos mediante UUIDs.
   Aserciones de Esquema: Se emplea match response == para asegurar que la API no cambie su contrato de datos inesperadamente.
   Independencia: Cada escenario es responsable de crear sus propios datos de prueba para evitar fallos en cascada.
