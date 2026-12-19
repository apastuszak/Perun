@echo off
rem Builds all Perun-Italic.designspace fonts. Needs: fontmake, skia-pathops and ttfautohint.
rem Output: autohinted\instance_ttf, instance_otf and variable_ttf, next to this script.
setlocal
cd /d "%~dp0"

python3 -m fontmake -i -a -o ttf --overlaps-backend pathops -m Perun-Italic.designspace || exit /b 1
python3 -m fontmake -i -o otf --overlaps-backend pathops -m Perun-Italic.designspace || exit /b 1
python3 -m fontmake -o variable -m Perun-Italic.designspace || exit /b 1

rem Remove the unhinted copies of the static TTFs
if exist instance_ttf rmdir /s /q instance_ttf

echo Done.
