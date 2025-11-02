@echo off
echo ================================================
echo   Litematica Printer Auto-Movement Builder
echo ================================================
echo.

:: Check for Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is NOT installed!
    echo.
    echo Please install Java 21 from:
    echo https://adoptium.net/temurin/releases/?version=21
    echo.
    pause
    exit /b 1
)

echo [OK] Java found
echo.

:: Ask user which version to build
echo Which Minecraft version do you want to build?
echo.
echo   1) 1.20.1
echo   2) 1.20.6  (Recommended)
echo   3) 1.21.10
echo   4) Build all versions (takes FOREVER!)
echo.
set /p choice="Enter choice (1-4): "

if "%choice%"=="1" set version=1.20.1
if "%choice%"=="2" set version=1.20.6
if "%choice%"=="3" set version=1.21.10
if "%choice%"=="4" set version=build

if "%version%"=="" (
    echo Invalid choice!
    pause
    exit /b 1
)

echo.
echo ================================================
echo   Building for Minecraft %version%
echo   This will take 5-15 minutes first time...
echo ================================================
echo.

if "%version%"=="build" (
    echo Building ALL versions (this takes a LONG time!)
    call gradlew.bat buildAndGather
) else (
    echo Building ONLY version %version%
    call gradlew.bat :%version%:build
)

echo.
if %errorlevel% equ 0 (
    echo ================================================
    echo   BUILD SUCCESSFUL!
    echo ================================================
    echo.
    echo Your JAR file is in:
    echo versions\%version%\build\libs\
    echo.
    echo Copy it to your .minecraft\mods\ folder!
    echo.
) else (
    echo ================================================
    echo   BUILD FAILED!
    echo ================================================
    echo.
    echo Check the error messages above.
    echo.
)

pause

