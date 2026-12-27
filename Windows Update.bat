@echo off
chcp 65001 >nul
title Управление обновлениями Windows
:menu
cls
echo ==========================================
echo    УПРАВЛЕНИЕ ОБНОВЛЕНИЯМИ WINDOWS
echo ==========================================
echo.
echo  [1] Отключить обновления
echo  [2] Включить обновления
echo  [3] Показать текущее состояние
echo  [0] Выход
echo.
set /p choice=Выберите пункт: 

if "%choice%"=="1" goto disable
if "%choice%"=="2" goto enable
if "%choice%"=="3" goto status
if "%choice%"=="0" exit
goto menu

:disable
echo.
echo Остановка и отключение служб...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
net stop dosvc >nul 2>&1
net stop UsoSvc >nul 2>&1
sc config wuauserv start= disabled >nul
sc config bits start= disabled >nul
sc config dosvc start= disabled >nul
sc config UsoSvc start= disabled >nul

echo Запрет автообновлений в реестре...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /t REG_DWORD /d 2 /f >nul

echo.
echo ГОТОВО: обновления ОТКЛЮЧЕНЫ.
pause
goto menu

:enable
echo.
echo Включение служб...
sc config wuauserv start= auto >nul
sc config bits start= auto >nul
sc config dosvc start= auto >nul
sc config UsoSvc start= auto >nul
net start wuauserv >nul 2>&1
net start bits >nul 2>&1
net start dosvc >nul 2>&1
net start UsoSvc >nul 2>&1

echo Удаление запрета из реестра...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /f >nul 2>&1

echo.
echo ГОТОВО: обновления ВКЛЮЧЕНЫ.
pause
goto menu

:status
echo.
echo --- Состояние служб ---
for %%s in (wuauserv bits dosvc UsoSvc) do (
    sc qc %%s | findstr /i "START_TYPE" >nul
    for /f "tokens=*" %%a in ('sc qc %%s ^| findstr /i "START_TYPE"') do echo %%s: %%a
)
echo.
echo --- Политика автообновления ---
reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate 2>nul || echo NoAutoUpdate: не задано (по умолчанию включено)
echo.
pause
goto menu
