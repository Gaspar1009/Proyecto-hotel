# Gestión hotelera — demostración académica

## Arranque en Eclipse
1. Instala JDK 17, MySQL 8 y Eclipse con Maven. Inicia MySQL y ejecuta database/crear.sql en Workbench.
2. Descomprime el ZIP. Eclipse: File > Import > Maven > Existing Maven Projects. Selecciona la carpeta que contiene pom.xml. Finish. Maven > Update Project si es necesario.
3. En Run Configurations > Java Application > Environment agrega DB_USER y DB_PASSWORD con tus credenciales MySQL (no las subas a GitHub). DB_URL es opcional. Alternativamente configura application.properties localmente sin publicar claves.
4. Ejecuta HotelApplication.java con Run As > Java Application. Espera Started HotelApplication. Alternativa con Maven instalado: mvn spring-boot:run.
5. Frontend: http://localhost:8080/ ; Swagger: http://localhost:8080/swagger-ui/index.html ; Postman: importa postman/Hotel.postman_collection.json y ejecuta las peticiones en orden. Si repites el registro usa otro correo. Los IDs se capturan automáticamente en la colección. En el frontend escribe los IDs reales.

## Sustentación
- Controller recibe HTTP; Service valida; Repository extiende JpaRepository; Model contiene entidades JPA. Hibernate crea tablas al iniciar. Reserva usa IDs de huésped y habitación con validación en servicio, no relaciones JPA ni claves foráneas explícitas.
- Registro POST /api/auth/registro devuelve 201. Login POST /api/auth/login devuelve 200 si las credenciales coinciden, 401 si no. BCrypt genera un hash con sal; no es cifrado reversible. En MySQL: SELECT id,email,password_hash FROM usuario; muestra solo usuarios de prueba.
- CRUD: POST 201, GET/PUT 200, DELETE 204, ID inexistente 404, datos inválidos 400, conflicto de reserva 409. Prueba crear huésped, habitación, reserva, consultar, actualizar y eliminar.
- Swagger documenta rutas; frontend consume la misma API. La validación de login es una demostración de credenciales, no crea sesión ni token; CRUD queda abierto. No desplegar públicamente sin autorización, HTTPS y mejoras de integridad/concurrencia.

## GitHub
Crea un repositorio vacío en tu cuenta. En la carpeta del proyecto ejecuta: git init; git add .; git commit -m "Proyecto hotelero"; git branch -M main; git remote add origin URL_DE_TU_REPOSITORIO; git push -u origin main. No publiques contraseñas. Comparte el enlace real con el instructor.

## Diagnóstico
Access denied: revisa credenciales MySQL. Unknown database: ejecuta el SQL. Port 8080 already in use: detén la otra aplicación. Dependencias rojas: verifica Internet y Maven Update Project. Este código no fue compilado ni probado contra MySQL en el entorno de generación; verifica antes de sustentar.
