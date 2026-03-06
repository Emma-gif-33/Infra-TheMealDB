@echo off
echo ---Lanzamiento de infraestructura de página de postres---

:: 1. Limpieza de contenedores previos
docker rm -f cont-back cont-front

:: 2. Construccion y ejecucion del Backend
echo Levantando Backend...
cd ../backend-desserts
docker build -t bff-postres .
docker run -d -p 3005:3000 --name cont-back bff-postres

:: 3. Construccion y ejecucion del Frontend
echo Levantando Frontend...
cd ../desserts-page
docker build --build-arg NEXT_PUBLIC_API_URL=http://host.docker.internal:3005/api -t front-postres .
docker run -d -p 3001:3000 --add-host=host.docker.internal:host-gateway --name cont-front front-postres

echo --- Aplicación desplegada en http://localhost:3001 ---
pause