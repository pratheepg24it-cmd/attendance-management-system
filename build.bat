@echo off
setlocal
set "SRC=src"
set "BIN=bin"
if not exist "%BIN%" mkdir "%BIN%"
for /r "%SRC%" %%f in (*.java) do (
  echo Compiling "%%f"
  javac --release 8 -d "%BIN%" -cp "%SRC%" "%%f"
  if errorlevel 1 goto :end
)
echo Build successful
exit /b 0
:end
echo Build failed
exit /b 1
