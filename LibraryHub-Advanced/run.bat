@echo off
cd /d "%~dp0"
where javac >nul 2>nul || (echo Install JDK 17 or newer and add it to PATH. & exit /b 1)
if not exist out mkdir out
javac --release 17 -encoding UTF-8 -d out src\Main.java
if errorlevel 1 exit /b 1
java -cp out Main %*
