@echo off
setlocal enabledelayedexpansion

REM ========================================
REM Maven Wrapper - Auto-downloads Maven
REM ========================================

pushd "%~dp0"

REM --- Find Java ---
set JAVA_CMD=
if defined JAVA_HOME (
    if exist "%JAVA_HOME%\bin\java.exe" (
        set JAVA_CMD="%JAVA_HOME%\bin\java.exe"
    )
)

if not defined JAVA_CMD (
    for %%i in (java.exe) do (
        set FOUND_JAVA=%%~$PATH:i
        if defined FOUND_JAVA (
            set JAVA_CMD="%FOUND_JAVA%"
            goto java_found
        )
    )
    echo ERROR: Java not found.
    echo Please install JDK and ensure java.exe is in PATH or set JAVA_HOME.
    pause
    exit /b 1
)

:java_found
%JAVA_CMD% -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not working properly
    pause
    exit /b 1
)

REM --- Maven Setup ---
set MAVEN_VERSION=3.9.6
set MAVEN_ZIP=apache-maven-%MAVEN_VERSION%-bin.zip
set MAVEN_DIR=.mvn\maven
set MAVEN_EXE=%MAVEN_DIR%\apache-maven-%MAVEN_VERSION%\bin\mvn.cmd

if not exist "%MAVEN_EXE%" (
    echo.
    echo [First-time setup] Downloading Maven %MAVEN_VERSION% ...
    
    if not exist "%MAVEN_DIR%" mkdir "%MAVEN_DIR%"
    
    REM Try PowerShell download
    powershell -Command "try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/%MAVEN_ZIP%' -OutFile '%MAVEN_DIR%\%MAVEN_ZIP%' } catch { Write-Error 'Download failed' }"
    
    if not exist "%MAVEN_DIR%\%MAVEN_ZIP%" (
        echo ERROR: Download failed. Check internet connection.
        echo You can manually download: https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/%MAVEN_ZIP%
        echo and extract to: %MAVEN_DIR%\
        pause
        exit /b 1
    )
    
    echo Extracting Maven...
    powershell -Command "Expand-Archive -Path '%MAVEN_DIR%\%MAVEN_ZIP%' -DestinationPath '%MAVEN_DIR%' -Force"
    del "%MAVEN_DIR%\%MAVEN_ZIP%"
    
    if exist "%MAVEN_EXE%" (
        echo Maven ready!
    ) else (
        echo ERROR: Extraction failed
        pause
        exit /b 1
    )
)

REM --- Run Maven ---
echo Running: mvn %*
echo.
"%MAVEN_EXE%" %*

popd
endlocal
