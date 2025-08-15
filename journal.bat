@ echo off
cls  
title list_directory
goto main
:main
dir \a
powershell -Command "ls"
if "%1"=="" (
    powershell -Command "ls"
) else (
    powershell -Command "ls '%1'"
)
cmd
pause>nul