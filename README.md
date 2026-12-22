# AgendaTurnos - Portal Web de Horas Médicas v1

Proyecto del portafolio técnico de la asignatura DevOps (DEVPS1301 - IACC). Corresponde a una aplicación web estática servida con Nginx en Docker, validada mediante GitHub Actions y monitoreada localmente con docker logs y docker stats.

## Estructura del repositorio

- src/index.html: portal principal con especialidades, horarios disponibles simulados, formulario demostrativo y estado del servicio.
- src/styles.css: estilos visuales del portal.
- src/verificacion.html: ruta de verificación operativa (/verificacion.html).
- Dockerfile: construcción de la imagen web usando nginx:alpine.
- compose.yaml: definición declarativa del servicio en el puerto 8080:80 con healthcheck.
- .github/workflows/ci-cd.yml: pipeline CI/CD con jobs separados (build, test y deploy).
- evidencias/: carpeta para respaldar capturas y registros locales.

## Requisitos previos

- Docker Desktop instalado y en ejecución.
- Git y navegador web.

## Pasos para ejecución local

1. Validar la sintaxis de Docker Compose:
   docker compose config

2. Construir y levantar el contenedor:
   docker compose up -d --build

3. Verificar estado y rutas en el navegador:
   - Estado: docker compose ps
   - Portal principal: http://localhost:8080
   - Verificación: http://localhost:8080/verificacion.html

4. Revisión de logs y métricas:
   - docker logs agenda-turnos-web
   - docker stats --no-stream agenda-turnos-web

5. Detener y limpiar el entorno:
   docker compose down --volumes
