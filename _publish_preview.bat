@ECHO OFF
REM Publish the built IG (output\) to https://gcangioli.github.io/hl7eu-ecg-preview/
REM Runs _publish_preview.sh with Git Bash (installed with Git for Windows).

SET "GIT_BASH=%ProgramFiles%\Git\bin\bash.exe"
IF NOT EXIST "%GIT_BASH%" (
    ECHO Git Bash not found in "%GIT_BASH%". Please install Git for Windows.
    PAUSE
    EXIT /B 1
)

PUSHD "%~dp0"
"%GIT_BASH%" ./_publish_preview.sh
SET "RC=%ERRORLEVEL%"
POPD

PAUSE
EXIT /B %RC%
