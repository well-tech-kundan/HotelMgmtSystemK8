@echo on
REM This is a batch file to deploy the entire application stack to Kubernetes.
REM Make sure Docker Desktop with Kubernetes is running before executing this.
REM Navigate to this directory in your terminal before running:
REM cd D:\Software Classes\JavaCodes\HotelMgmtSystemK8\k8s-manifests

REM --- Old code (ignored, as requested) ---
REM kubectl apply -f hotel-app-deployment.yaml
REM kubectl apply -f nginx-configmap.yaml
REM kubectl apply -f nginx-deployment.yaml  <-- This line was active, now commented out
REM kubectl apply -f nginx-service.yaml

:: --- 1. Deploy MySQL Persistent Volume Claim ---
echo.
echo Applying MySQL Persistent Volume Claim...
kubectl apply -f mysql-pvc.yaml

:: --- 2. Deploy MySQL Database (Deployment and Service) ---
echo.
echo Applying MySQL Deployment and Service...
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml

:: --- OPTIONAL WAIT & VERIFY for MySQL ---
echo.
echo Waiting for MySQL to start...
timeout /t 30 /nobreak >nul
kubectl get pods -l app=mysql
kubectl describe service mysql-service
echo --- End MySQL verification ---

:: --- 3. Deploy Spring Boot Application (Deployment and Service) ---
echo.
echo Applying Hotel App Deployment and Service...
REM (Make sure your application.properties/yaml is updated to point to 'mysql-service:3306')
REM (And you've rebuilt your Spring Boot Docker image)
kubectl apply -f hotel-app-deployment.yaml
kubectl apply -f hotel-app-service.yaml

:: --- OPTIONAL WAIT & VERIFY for Spring Boot App ---
echo.
echo Waiting for Spring Boot app to start and connect to MySQL...
timeout /t 45 /nobreak >nul
kubectl get pods -l app=hotel-app
REM You might want to get logs of a Spring Boot pod here to check DB connection
REM Example: kubectl logs $(kubectl get pods -l app=hotel-app -o jsonpath='{.items[0].metadata.name}')
echo --- End Spring Boot verification ---

:: --- 4. Deploy Nginx (ConfigMap, Deployment, and Service) ---
echo.
echo Applying Nginx ConfigMap, Deployment, and Service...
REM (Nginx depends on hotel-app-service being available)
kubectl apply -f nginx-configmap.yaml
kubectl apply -f nginx-deployment.yaml
kubectl apply -f nginx-service.yaml

:: --- FINAL VERIFICATION ---
echo.
echo Final verification of all components...
kubectl get pods
kubectl get services
echo.
echo Access your app at http://localhost:30080/
echo.