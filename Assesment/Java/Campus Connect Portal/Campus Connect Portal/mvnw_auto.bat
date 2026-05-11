@echo off
setlocal enabledelayedexpansion

echo ========================================
echo Maven Wrapper for Campus Connect Portal
echo ========================================
echo.

REM Get script directory
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%"

REM Check Java
if not defined JAVA_HOME (
    echo ERROR: JAVA_HOME is not set
    echo Please set JAVA_HOME to your JDK installation directory
    echo Example: setx JAVA_HOME "C:\Program Files\Java\jdk-21"
    pause
    exit /b 1
)

if not exist "%JAVA_HOME%\bin\java.exe" (
    echo ERROR: Java not found at %JAVA_HOME%\bin\java.exe
    echo Please install JDK and set JAVA_HOME correctly
    pause
    exit /b 1
)

REM Maven version
set MAVEN_VERSION=3.9.6
set MAVEN_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/apache-maven-%MAVEN_VERSION%-bin.zip
set MAVEN_DIR=%SCRIPT_DIR%.mvn\maven
set MAVEN_BIN=%MAVEN_DIR%\apache-maven-%MAVEN_VERSION%\bin\mvn.cmd

REM Check if Maven already downloaded
if exist "%MAVEN_BIN%" (
    echo Using existing Maven %MAVEN_VERSION%
    goto run_maven
)

echo First run: Downloading Maven %MAVEN_VERSION% ...
echo This may take a minute...

REM Create directories
if not exist "%MAVEN_DIR%" mkdir "%MAVEN_DIR%"

REM Try to download with PowerShell (built into Windows 10+)
powershell -Command "Invoke-WebRequest -Uri '%MAVEN_URL%' -OutFile '%MAVEN_DIR%\maven.zip'"

if errorlevel 1 (
    echo ERROR: Failed to download Maven
    echo Please check your internet connection or download manually:
    echo   %MAVEN_URL%
    echo and extract to: %MAVEN_DIR%\
    pause
    exit /b 1
)

echo Extracting Maven...
powershell -Command "Expand-Archive -Path '%MAVEN_DIR%\maven.zip' -DestinationPath '%MAVEN_DIR%' -Force"
del "%MAVEN_DIR%\maven.zip"

if exist "%MAVEN_BIN%" (
    echo Maven installed successfully!
) else (
    echo ERROR: Extraction failed
    pause
    exit /b 1
)

:run_maven
echo Running Maven...
echo.

"%MAVEN_BIN%" %*

endlocal
