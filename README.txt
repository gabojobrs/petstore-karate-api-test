EJERCICIO 2 – Pruebas de API REST con Karate

✔ Herramienta utilizada:
Karate Framework
Versión utilizada: karate-core 1.4.1

✔ Pre-requisitos:
- Tener instalado Java JDK (recomendado 11+)
- Tener configurado Maven o Gradle en el proyecto
- Tener IntelliJ IDEA (u otro IDE compatible)
- Tener conexión a internet para acceder a https://petstore.swagger.io/v2

✔ Estructura del proyecto:
El proyecto contiene las siguientes features:
1. create-user.feature: Crea un nuevo usuario
2. get-user.feature: Obtiene los datos del usuario creado
3. update-user.feature: Actualiza nombre y email del usuario
4. get-updated-user.feature: (opcional) Verifica los cambios
5. delete-user.feature: Elimina el usuario por su username

✔ Runner:
- Se incluye un archivo `RunnerTest.java` para ejecutar todos los tests de Karate.
- Las pruebas generan reporte HTML automáticamente en `target/karate-reports`.

✔ Ejecución paso a paso:
1. Clonar el repositorio o descargar el ZIP.
2. Abrir el proyecto con IntelliJ.
3. Asegurarse que las dependencias de Karate están configuradas en `pom.xml` o `build.gradle`.
4. Ejecutar el Runner desde el archivo `RunnerTest.java` (clic derecho > Run).
5. Verificar los resultados en:
   `target/karate-reports/karate-summary.html`

✔ Datos utilizados:
Se usaron los siguientes datos de prueba:
- Username: juan123
- Email inicial: juan@example.com
- Email actualizado: juancarlos@example.com

✔ Validaciones realizadas:
- Verificación de status code (200)
- Validación del contenido de respuesta (campos `username`, `email`, `code`)
- Flujo completo: crear → obtener → actualizar → verificar → eliminar
