@echo off
rem Quick build of every upright format, without hinting. For release fonts use build_fonts.bat.
cd /d "%~dp0"
python3 -m fontmake -i --overlaps-backend pathops -m Perun.designspace || exit /b 1
