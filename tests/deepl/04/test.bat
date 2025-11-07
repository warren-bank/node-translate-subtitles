@echo off

set DIR=%~dp0.

rem :: declare variables "DEEPL_TRANSLATE_API_KEY" and "DEEPL_TRANSLATE_API_URL"
call "%DIR%\..\..\DEEPL_TRANSLATE_API_CREDENTIALS.bat"

set input_tpl=%DIR%\..\..\data\input
set input_dir=%DIR%\1-input

goto :start

:scaffold_input_dir
  if exist "%input_dir%" rmdir /Q /S "%input_dir%"
  mkdir "%input_dir%"
  copy "%input_tpl%\file.srt" "%input_dir%\file.srt"
  copy "%input_tpl%\file.vtt" "%input_dir%\file.vtt"
  goto :eof

:translate-subtitles
  call node "%DIR%\..\..\..\bin\translate-subtitles.js" -s "deepl" %*
  goto :eof

:start
call :scaffold_input_dir

set input_path=%input_dir%
set output_path=%DIR%\2-output
set log_file=%output_path%\test.log

if exist "%output_path%" rmdir /Q /S "%output_path%"
mkdir "%output_path%"

call :translate-subtitles -i "en" -o "es" -I "%input_path%" -O "%output_path%" --nr --nb -d >"%log_file%" 2>&1
