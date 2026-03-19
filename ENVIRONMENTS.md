# Guía de Entornos y Configuración Dinámica (Flavors)

¡Bienvenido al proyecto! Este aplicativo ha sido orquestado bajo los rigurosos estándares de **Clean Architecture y los Principios S.O.L.I.D.** 

Por razones de seguridad y abstracción, **NUNCA guardamos URLs de APIs, contraseñas, o Tokens quemados (hardcoded) explícitamente en el código de nuestros Repositorios.** Todo se inyecta dinámicamente en tiempo de compilación.

---

## 1. El Emisor: `environment.dart`
Toda la recepción de variables se centraliza en un único archivo:
`lib/core/constants/environment/environment.dart`

Si necesitas que la app aprenda una nueva variable secreta (Ej: Llave de Google Maps), debes abrir ese archivo y agregarla utilizando estrictamente `String.fromEnvironment`. 

El código fuente de toda la aplicación consume las constantes generadas en esa clase. Ningún archivo está autorizado a adivinar manualmente la configuración del entorno.

---

## 2. Cómo compilar y ejecutar (Vía Terminal)
Si estás operando o diagnosticando la aplicación desde la terminal, jamás ejecutes un simple `flutter run`. Dependiendo hacia qué base de datos quieras apuntar, debes inyectar el entorno explícitamente:

- **Desarrollo (Apuntando a APIs Falsas/Locales):**
  `flutter run --dart-define=ENV=dev --dart-define=API_TOKEN=TuTokenLocal`

- **Pruebas y QA (Staging):**
  `flutter run --dart-define=ENV=stg --dart-define=API_TOKEN=TokenParaTesters`

- **Generar Instalador Final Absoluto (Producción):**
  `flutter build appbundle --dart-define=ENV=prod --dart-define=API_TOKEN=TokenRealDeProduccion`

---

## 3. Cómo usar Visual Studio Code (Opción Recomendada)
Para no escribir la inyección completa en consola diariamente, automatizamos el arranque a través del archivo `.vscode/launch.json`.

**Paso a paso para el uso diario:**
1. Ve a la pestaña lateral izquierda de **"Ejecución y Depuración"** (Run and Debug).
2. En la parte superior, verás un menú desplegable.
3. Elige el perfil donde deseas ejecutar la aplicación:
   - 🚀 `Solid DEV (Entorno Local)`
   - 🛠️ `Solid STG (Servidor Pruebas)`
   - 🔥 `Solid PROD (Modo Release)`
4. Presiona el botón verde de Play o "F5". El IDE se encargará tras bambalinas de llamar al compilador e insertarle exactamente las variables correspondientes contenidas en el JSON.

*Nota:* Si necesitas renovar un token caducado temporalmente en tu máquina local, simplemente edita el valor dentro del archivo `launch.json`.

---

## 4. Beneficios Arquitectónicos de esta decisión
1. **Open/Closed Principle (OCP):** Puedes crear 20 entornos nuevos u 80 variables secretas extra en tu máquina, y la lógica de enrutamiento o repositorios jamás sufrirá alteraciones. La inyección es agnóstica a la arquitectura.
2. **Seguridad Nativa Invulnerable:** A diferencia de archivos texto planos `.env` (que viajan peligrosamente desempacados en el APK vulnerando las contraseñas), todo lo inyectado por `--dart-define` pasa por un intérprete de compilación AOT de Dart convirtiendo tus keys privadas en binario ofuscado de bajo nivel, frustrando los intentos de ingeniería inversa.
