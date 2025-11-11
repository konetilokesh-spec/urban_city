@echo off
REM Build script: builds the parent aggregator and the auth_service module so the parent POM is resolvable.
REM Usage: double-click or run from cmd in this folder.

pushd %~dp0
echo Working in %CD%

REM Use the Maven wrapper if present, otherwise try system mvn
if exist mvnw.cmd (
  echo Using mvnw.cmd to build auth_service and required modules...
  call mvnw.cmd -pl auth_service -am clean package -DskipTests
) else (
  echo mvnw.cmd not found, trying system mvn...
  mvn -pl auth_service -am clean package -DskipTests
)
 
if %ERRORLEVEL% NEQ 0 (
  echo Build failed with exit code %ERRORLEVEL%.
  popd
  exit /b %ERRORLEVEL%
)

echo Build finished successfully.
popd
exit /b 0
