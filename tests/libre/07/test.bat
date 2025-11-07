@echo off

set DIR=%~dp0.

rem :: declare variables "LIBRE_TRANSLATE_API_KEY" and "LIBRE_TRANSLATE_API_URL"
call "%DIR%\..\..\LIBRE_TRANSLATE_API_CREDENTIALS.bat"

set input_tpl=%DIR%\..\..\data\input
set input_dir=%DIR%\1-input

goto :start

:scaffold_input_dir
  if exist "%input_dir%" rmdir /Q /S "%input_dir%"
  mkdir "%input_dir%"
  xcopy "%input_tpl%" "%input_dir%" /I /S /E /Q
  goto :eof

:translate-subtitles
  call node "%DIR%\..\..\..\bin\translate-subtitles.js" -s "libre" %*
  goto :eof

:start
call :scaffold_input_dir

set input_path=%input_dir%
set output_path=%DIR%\2-output
set log_file=%output_path%\test.log

if exist "%output_path%" rmdir /Q /S "%output_path%"
mkdir "%output_path%"

call :translate-subtitles -i "en" -o "ru" -I "%input_path%" -O "%output_path%" -r -m --nr --nb -d >"%log_file%" 2>&1
