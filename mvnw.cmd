@echo off
setlocal

set "MAVEN_VERSION=3.9.9"
set "MAVEN_BASE=%USERPROFILE%\.maven"
set "MAVEN_HOME=%MAVEN_BASE%\apache-maven-%MAVEN_VERSION%"
set "MAVEN_ZIP=%TEMP%\apache-maven-%MAVEN_VERSION%-bin.zip"

where java >nul 2>nul
if errorlevel 1 (
    echo ERROR: Java was not found.
    echo Install JDK 17 or newer, then open a new terminal.
    exit /b 1
)

if not exist "%MAVEN_HOME%\bin\mvn.cmd" (
    echo Maven is not installed. Downloading Apache Maven %MAVEN_VERSION%...
    if not exist "%MAVEN_BASE%" mkdir "%MAVEN_BASE%"

    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.9/apache-maven-3.9.9-bin.zip' -OutFile '%MAVEN_ZIP%'; Expand-Archive -LiteralPath '%MAVEN_ZIP%' -DestinationPath '%MAVEN_BASE%' -Force; Remove-Item -LiteralPath '%MAVEN_ZIP%' -Force"

    if errorlevel 1 (
        echo ERROR: Maven download or extraction failed.
        echo Check your internet connection and try again.
        exit /b 1
    )
)

call "%MAVEN_HOME%\bin\mvn.cmd" %*
exit /b %ERRORLEVEL%
