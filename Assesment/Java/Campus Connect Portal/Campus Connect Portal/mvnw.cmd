@rem##############################################################################
@rem Maven Wrapper Start-up Script for Windows (CMD)
@rem##############################################################################

@echo off
setlocal

set DIRNAME=%~dp0
if "%DIRNAME%" == "" set DIRNAME=.

if not defined JAVA_HOME (
    echo ERROR: JAVA_HOME is not set && set EXITCODE=1 && goto end
)

:init
set _JAVACMD=%JAVA_HOME%\bin\java.exe
if exist "%_JAVACMD%" goto initJava

echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
set EXITCODE=1
goto end

:initJava
set WRAPPER_JAR="%DIRNAME%\.mvn\wrapper\maven-wrapper.jar"
if not exist %WRAPPER_JAR% (
    echo ERROR: Maven Wrapper JAR not found at %WRAPPER_JAR%
    echo Please run 'mvn -N io.takari:maven:wrapper' to generate wrapper files
    set EXITCODE=1
    goto end
)

rem Do not insert empty line
set MAVEN_OPTS=
set MAVEN_CMD_LINE_ARGS=%*

call "%_JAVACMD%" %MAVEN_OPTS% -jar %WRAPPER_JAR% %MAVEN_CMD_LINE_ARGS%
set EXITCODE=%errorlevel%

:end
endlocal
exit /b %EXITCODE%
