@echo off
rem Lanzador Windows para script laboratorio local 1 zona ssh (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0script-laboratorio-local-1-zona-ssh.ps1" %*
exit /b %ERRORLEVEL%
