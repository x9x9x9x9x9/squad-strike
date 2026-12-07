@echo off
REM TEMP: A/B test for Kirby's Donkey Kong copy ("goo" hat) and the grey
REM flash on his Falcon/Ganondorf copies. Runs three short debug matches in
REM a row; close each game window to start the next. Writes kirby-test-*.log.
setlocal
cd /d "%~dp0"

set DISC=
if exist "%~dp0melee.ciso" set DISC=melee.ciso
if exist "%~dp0melee.iso" set DISC=melee.iso
if not defined DISC (
    for %%i in ("%~dp0*.iso" "%~dp0*.ciso") do (
        if not defined DISC if exist "%%~fi" set DISC="%%~nxi"
    )
)

set MELEE_DEBUG=1
set MELEE_BOOT_SCENE=vs
set MELEE_DEBUG_VS_P1=4
set SDL_AUDIO_DRIVER=directsound

echo.
echo You are Kirby (port 1). The other fighter stands still.
echo In each match: inhale them, swallow, look at Kirby's hat,
echo then use neutral B a few times. Close the window when done.
echo.
echo Match 1 of 3: Kirby vs Donkey Kong, as the current release does it.
pause
set MELEE_DEBUG_VS_P2=1
set MELEE_KB_HAT_TEST=0
set MELEE_LOG_FILE=kirby-test-1.log
set MELEE_WINDOW_TITLE=TEST 1 - DK copy, current
melee.exe %DISC%

echo.
echo Match 2 of 3: Kirby vs Donkey Kong, with the Game and Watch fix undone.
pause
set MELEE_KB_HAT_TEST=3
set MELEE_LOG_FILE=kirby-test-2.log
set MELEE_WINDOW_TITLE=TEST 2 - DK copy, fix undone
melee.exe %DISC%

echo.
echo Match 3 of 3: Kirby vs Captain Falcon. Copy him and Falcon Punch.
pause
set MELEE_DEBUG_VS_P2=0
set MELEE_KB_HAT_TEST=0
set MELEE_EF_LOG=1
set MELEE_LOG_FILE=kirby-test-3.log
set MELEE_WINDOW_TITLE=TEST 3 - Falcon copy
melee.exe %DISC%

echo.
echo Done. Tell me whether the DK hat looked right in match 1 or 2, and
echo send kirby-test-1.log, kirby-test-2.log and kirby-test-3.log.
pause
