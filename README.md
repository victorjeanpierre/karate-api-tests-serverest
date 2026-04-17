# Karate API Tests - ServeRest

Este proyecto contiene una suite de pruebas automatizadas para la API de usuarios de ServeRest utilizando Karate DSL.

## Requisitos previos
- Java 11+
- Maven 3.6+

## Instalación
1. Clona el repositorio:
   ```
   git clone <URL_DEL_REPOSITORIO>
   ```
2. Ingresa al directorio del proyecto:
   ```
   cd karate-api-tests-serverest
   ```

## Ejecución de pruebas
Ejecuta todas las pruebas con:
```bash
mvn test
```

Los reportes HTML se generan en `target/karate-reports/`.

## Estructura del proyecto
- `src/test/java/serverest/users/` - Features y helpers para pruebas de usuarios
- `src/test/java/karate-config.js` - Configuración global de Karate
- `CasosDePrueba.md` - Documentación de casos de prueba automatizados

## Helpers
La generación de datos dinámicos (emails, nombres, etc.) se realiza mediante `helpers.js` para evitar duplicados y facilitar la reutilización.

## Buenas prácticas
- Cada feature es independiente y limpia sus datos.
- Se incluyen escenarios positivos y negativos.
- Se validan los esquemas de las respuestas.

## Estrategia de Automatización y Patrones Utilizados

- **Independencia de features:** Cada archivo `.feature` es autónomo, crea y limpia sus propios datos, evitando dependencias entre pruebas y garantizando repetibilidad.
- **Helpers reutilizables:** Se utiliza `helpers.js` para la generación dinámica de datos (emails, nombres, etc.), asegurando unicidad y evitando colisiones en los tests.
- **Cobertura positiva y negativa:** Se implementan escenarios "happy path" y negativos para cada endpoint, validando tanto el funcionamiento esperado como los errores y restricciones de la API.
- **Validación de esquemas:** Se emplean aserciones de esquema (`match response == { ... }`) para asegurar la estructura y tipos de las respuestas, facilitando el mantenimiento y la detección temprana de cambios en la API.
- **Documentación y trazabilidad:** Todos los casos de prueba están documentados en `CasosDePrueba.md` con ejemplos en Gherkin, facilitando la trazabilidad y revisión.
- **Buenas prácticas Karate DSL:** Uso de `Background` para configuración común, variables y helpers, y separación clara de escenarios.

---

## Criterios de Evaluación Cubiertos

1. **Funcionalidad completa de los tests automatizados:**
   - Todos los endpoints CRUD de usuarios están cubiertos con escenarios positivos y negativos.
2. **Calidad y legibilidad del código Karate DSL:**
   - Los features son claros, concisos y siguen la sintaxis estándar de Karate/Gherkin.
3. **Cobertura de casos positivos y negativos:**
   - Cada operación tiene al menos un escenario "happy path" y uno negativo documentado y automatizado.
4. **Correcta validación de respuestas y esquemas JSON:**
   - Se validan los esquemas de las respuestas en todos los escenarios principales.
5. **Manejo adecuado de datos de prueba:**
   - Los datos se generan dinámicamente y se limpian al finalizar cada prueba.
6. **Organización del proyecto y estructura de los feature files:**
   - Estructura modular por endpoint, helpers centralizados y documentación clara.
7. **Claridad en la documentación y README:**
   - Este README y `CasosDePrueba.md` explican la estrategia, estructura y casos cubiertos.

---

