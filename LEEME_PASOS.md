# Cómo montar el esqueleto (en tu PC)

Carpeta del proyecto sugerida: `C:\Users\Usuario\develop\analizador-dam`

## 1. Carpeta y archivos raíz
Copia `docker-compose.yml`, `.env.example` y `.gitignore` a la raíz del proyecto.
Copia `.env.example` como `.env` y cambia las dos contraseñas.

## 2. MySQL
```
docker compose up -d
docker compose ps
```
El estado debe ser `healthy` (tarda ~30 s la primera vez).

## 3. Backend
1. VS Code → F1 → "Spring Initializr: Create a Maven Project".
2. Group `com.dam`, Artifact `analizador`, Java 21, Packaging Jar.
3. Dependencias: Spring Web, Spring Data JPA, MySQL Driver, Validation, Flyway Migration.
4. Guárdalo como carpeta `backend` dentro del proyecto.
5. Copia el contenido de `backend-src/main/` dentro de `backend/src/main/`
   (java/com/dam/analizador/*.java, resources/application.properties y resources/db/migration/V1__init.sql).
   Sustituye el application.properties que genera Initializr.
6. Ejecuta (en la carpeta backend): `.\mvnw.cmd spring-boot:run`
7. Prueba: http://localhost:8080/api/companies/NVDA

Si usas Spring Boot 4 y Flyway no se ejecuta, comprueba que la dependencia sea `spring-boot-starter-flyway`
y que también esté `flyway-mysql`. Pega el error si algo falla.

## 4. App Flutter
```
cd C:\Users\Usuario\develop\analizador-dam
flutter create app
cd app
flutter pub add http
```
Copia `app-lib/main.dart`, `app-lib/models/` y `app-lib/services/` dentro de `app/lib/`
(sustituye el main.dart). Con el backend en marcha:
```
flutter run -d chrome
```
Escribe NVDA y pulsa Analizar.

## 5. Git
```
git init
git add .
git commit -m "Esqueleto inicial: MySQL, backend Spring Boot y app Flutter"
```
Comprueba con `git status` que `.env` NO aparece.
