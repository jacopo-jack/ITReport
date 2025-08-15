@echo off
title Cli_explorer
cls
goto main

:: routine main come int main() {} in C per traduzione
:main
cd "%userprofile%\Desktop"
dir 

if not exist "ITRoadmap" (
    cls 
    echo File o cartella 'ITRoadmap' non trovata.
	echo Creazione cartella 'ITRoadmap' in corso
	mkdir "ITRoadmap"
	dir
) else (
    cls
    cd "ITRoadmap"
    dir
)

goto directory

:directory
if not exist "DMS" (
    cls 
    echo File o cartella 'DMS' non trovata.
    echo Creazione 'DMS' in corso...
    mkdir "DMS"
) 
cd "DMS"

:: Alla fine di directory vai a flavours
goto flavours

:flavours
if not exist "flavours" (
    cls 
    echo File o cartella 'flavours' non trovata.
    echo Creazione 'flavours' in corso...
    mkdir "flavours"
) 
cd "flavours"

if exist "windows" (
    cd "windows"
    echo %cd%
) else (
    cls 
    echo Creazione cartella 'windows' in corso...
    mkdir "windows"
    cd "windows"
	echo cls > cli_explorer.bat
    echo %cd%
)
:: per creare automaticamente parte dello script in powershell
cd "windows"
echo Write-Output "Cli_explorer" > cli_explorer.ps1
cd .. 
:: Gestione del flavour 'linux'
if exist "linux" (
    cd "linux"
    echo %cd%
) else (
    cls
    echo Creazione cartella 'linux' in corso...
    mkdir "linux"
    cd "linux"
    echo #!/bin/bash > cli_explorer_linux.sh
    echo %cd%
)

:: Generazione di uno script Bash
echo #!/bin/bash > cli_explorer_linux.sh
echo echo "Cli_explorer!" >> cli_explorer_linux.sh
cd /home/desktop >> cli_explorer_linux.sh
:: bisogna far così se no non trova i file e comunque del per l'operazione delete non l'ho implementata
cd %userprofile%\Desktop
copy "DMS" ITRoadmap
cmd
pause >nul
