@echo off

echo Building Eureka Server...
cd eureka-server
call mvn clean package -DskipTests
if errorlevel 1 goto error

cd ..

echo Building User Service...
cd user-service
call mvn clean package -DskipTests
if errorlevel 1 goto error

cd ..

echo Building Product Service...
cd product-service
call mvn clean package -DskipTests
if errorlevel 1 goto error

cd ..

echo Building Order Service...
cd order-service
call mvn clean package -DskipTests
if errorlevel 1 goto error

cd ..

echo Building API Gateway...
cd api-gateway
call mvn clean package -DskipTests
if errorlevel 1 goto error

cd ..

echo.
echo All projects built successfully!
pause
exit /b 0

:error
echo.
echo BUILD FAILED! Check the project mentioned above.
pause
exit /b 1