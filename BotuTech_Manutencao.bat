@echo off
:: ============================================================
::  BOTUTECH INFORMATICA - SCRIPT PROFISSIONAL DE MANUTENCAO
::  Autor: Anderson Serrano
::  Versao: 1.0
:: ============================================================
title  BOTUTECH - Rotinas de Manutenção Profissional
color 0A
mode con: cols=85 lines=30

:: === Definir pasta de logs ================================
set "logdir=%~dp0Logs"
if not exist "%logdir%" mkdir "%logdir%"
set "logfile=%logdir%\Log_%date:~6,4%-%date:~3,2%-%date:~0,2%_%time:~0,2%h%time:~3,2%m.txt"

echo ============================================================ >> "%logfile%"
echo BOTUTECH - LOG DE MANUTENCAO >> "%logfile%"
echo Data: %date%  Hora: %time% >> "%logfile%"
echo Computador: %computername%  Usuario: %username% >> "%logfile%"
echo ============================================================ >> "%logfile%"
echo. >> "%logfile%"

:MENU
cls
echo ============================================================
echo        BOTUTECH - MENU DE MANUTENCAO PROFISSIONAL
echo ============================================================
echo.
echo   1)  Limpeza de Lixeira e Temporarios
echo   2)  Limpeza Avancada (Temp, Prefetch, Cache DNS)
echo   3)  Verificar e Corrigir Arquivos do Sistema (SFC)
echo   4)  Verificar Disco (CHKDSK)
echo   5)  Atualizar Windows Defender
echo   6)  Exibir Informacoes do Sistema
echo   7)  Reiniciar Explorer (corrigir travamentos)
echo   8)  Reiniciar o Computador
echo   9)  Abrir Pasta de Logs
echo   0)  Sair
echo.
set /p opcao=Escolha uma opcao e pressione [ENTER]: 

if "%opcao%"=="1" goto LIMPEZA
if "%opcao%"=="2" goto LIMPEZA_AVANCADA
if "%opcao%"=="3" goto SFC
if "%opcao%"=="4" goto CHKDSK
if "%opcao%"=="5" goto DEFENDER
if "%opcao%"=="6" goto INFO
if "%opcao%"=="7" goto EXPLORER
if "%opcao%"=="8" goto REINICIAR
if "%opcao%"=="9" goto LOGS
if "%opcao%"=="0" goto SAIR

echo.
echo  Opcao invalida. Tente novamente.
pause
goto MENU

:LIMPEZA
cls
echo  LIMPEZA DE LIXEIRA E TEMPORARIOS...
echo [LIMPEZA BASICA] >> "%logfile%"
echo - Limpando Lixeira... >> "%logfile%"
powershell -command "Clear-RecycleBin -Force" >> "%logfile%" 2>&1

echo - Limpando %TEMP%... >> "%logfile%"
del /s /f /q "%temp%\*.*" >nul 2>&1

echo - Limpando C:\Windows\Temp... >> "%logfile%"
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1

echo Concluido!
echo.
pause
goto MENU

:LIMPEZA_AVANCADA
cls
echo  LIMPEZA AVANCADA...
echo [LIMPEZA AVANCADA] >> "%logfile%"
echo - Limpando Prefetch... >> "%logfile%"
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1

echo - Limpando Cache DNS... >> "%logfile%"
ipconfig /flushdns >> "%logfile%" 2>&1

echo - Limpando temporarios adicionais...
del /s /f /q "%userprofile%\AppData\Local\Temp\*.*" >nul 2>&1

echo Limpeza Avancada concluida!
echo.
pause
goto MENU

:SFC
cls
echo  VERIFICANDO ARQUIVOS DO SISTEMA...
echo [SFC /SCANNOW] >> "%logfile%"
sfc /scannow >> "%logfile%" 2>&1
echo Verificacao concluida. Resultado salvo no log.
pause
goto MENU

:CHKDSK
cls
echo  VERIFICACAO DE DISCO...
echo [CHKDSK] >> "%logfile%"
echo Sera necessario reiniciar para corrigir erros. >> "%logfile%"
chkdsk C: /F /R >> "%logfile%" 2>&1
echo.
echo Verificacao agendada. Reinicie o PC para concluir.
pause
goto MENU

:DEFENDER
cls
echo  ATUALIZANDO WINDOWS DEFENDER...
echo [DEFENDER UPDATE] >> "%logfile%"
"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -SignatureUpdate >> "%logfile%" 2>&1
echo Atualizacao concluida!
pause
goto MENU

:INFO
cls
echo  INFORMACOES DO SISTEMA
echo [INFO SISTEMA] >> "%logfile%"
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Manufacturer" /C:"System Model" /C:"Total Physical Memory"
echo.
systeminfo >> "%logfile%" 2>&1
pause
goto MENU

:EXPLORER
cls
echo  REINICIANDO EXPLORER...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
echo Explorer reiniciado com sucesso.
echo [REINICIO EXPLORER] >> "%logfile%"
pause
goto MENU

:REINICIAR
cls
echo  O computador sera reiniciado em 10 segundos...
shutdown /r /t 10
echo [REINICIAR PC] >> "%logfile%"
pause
goto MENU

:LOGS
cls
echo  ABRINDO PASTA DE LOGS...
start "" "%logdir%"
goto MENU

:SAIR
echo.
echo  Manutencao finalizada. Log salvo em:
echo %logfile%
echo.
timeout /t 3 >nul
exit
