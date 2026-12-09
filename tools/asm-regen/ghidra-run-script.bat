@echo off
REM 通用 Jython 驱动；写入前先用 --read-only 检查，正式运行会保存工程。
REM Usage: ghidra-run-script.bat [--read-only] <ScriptName.py|script-path> [args...]
setlocal DisableDelayedExpansion
for %%R in ("%~dp0..\..") do set "REPO_ROOT=%%~fR"
set "READ_ONLY="
if /I "%~1"=="--read-only" (
    set "READ_ONLY=-readOnly"
    shift
)
if "%~1"=="" (
    echo Usage: %~nx0 [--read-only] ^<ScriptName.py^|script-path^> [args...]
    exit /b 2
)
if not defined GHIDRA_HOME (
    if exist "%REPO_ROOT%\LOCAL.md" (
        for /f "tokens=2 delims=`" %%G in ('findstr /R /C:"^| Ghidra [0-9]" "%REPO_ROOT%\LOCAL.md"') do set "GHIDRA_HOME=%%G"
    )
)
if not defined GHIDRA_HOME (
    echo ERROR: Define GHIDRA_HOME or the Ghidra version row in LOCAL.md.
    exit /b 2
)
set "HEADLESS=%GHIDRA_HOME%\support\analyzeHeadless.bat"
if not exist "%HEADLESS%" (
    echo ERROR: analyzeHeadless.bat not found. Check GHIDRA_HOME or LOCAL.md.
    exit /b 2
)
set "SCRIPT_FILE="
if exist "%REPO_ROOT%\tools\ghidra-labeling\%~1" set "SCRIPT_FILE=%REPO_ROOT%\tools\ghidra-labeling\%~1"
if not defined SCRIPT_FILE if exist "%REPO_ROOT%\%~1" set "SCRIPT_FILE=%REPO_ROOT%\%~1"
if not defined SCRIPT_FILE if exist "%~1" set "SCRIPT_FILE=%~1"
if not defined SCRIPT_FILE (
    echo ERROR: Script file not found: %~1
    exit /b 2
)
for %%F in ("%SCRIPT_FILE%") do (
    set "SCRIPT_DIR=%%~dpF"
    set "SCRIPT_NAME=%%~nxF"
)
REM 去掉目录末尾反斜线，避免 Java 命令行把结束引号转义。
set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"
shift
set "SCRIPT_ARGS="
:collect_args
if "%~1"=="" goto run
set SCRIPT_ARGS=%SCRIPT_ARGS% "%~1"
shift
goto collect_args
:run
echo [ghidra-run] script=%SCRIPT_NAME% mode=%READ_ONLY%
call "%HEADLESS%" "%REPO_ROOT%\ghidra" "Yu-Gi-Oh WCT 2006" ^
    -process "2343.gba" -noanalysis %READ_ONLY% ^
    -scriptPath "%SCRIPT_DIR%" -postScript "%SCRIPT_NAME%" %SCRIPT_ARGS%
set "RUN_EXIT=%ERRORLEVEL%"
endlocal & exit /b %RUN_EXIT%
