@echo off
set CHROME_EXECUTABLE=%LOCALAPPDATA%\Programs\Opera GX\opera.exe
set PATH=C:\src\flutter\bin;%PATH%
cd /d "%~dp0"
flutter run -d chrome
