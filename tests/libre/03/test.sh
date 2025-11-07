#!/usr/bin/env bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# declare variables "LIBRE_TRANSLATE_API_KEY" and "LIBRE_TRANSLATE_API_URL"
source "${DIR}/../../LIBRE_TRANSLATE_API_CREDENTIALS.sh"

input_tpl="${DIR}/../../data/input"
input_dir="${DIR}/data"

function scaffold_input_dir {
  [ -d "$input_dir" ] && rm -rf "$input_dir"
  mkdir -p "$input_dir"
  cp "${input_tpl}/file.srt" "${input_dir}/file.srt"
}

function translate-subtitles {
  node "${DIR}/../../../bin/translate-subtitles.js" -s 'libre' "$@"
}

scaffold_input_dir

input_path="${input_dir}/file.srt"
output_path="$input_dir"
log_file="${output_path}/test.log"

translate-subtitles -i 'en' -o 'de' -I "$input_path" --nr --nb -d >"$log_file" 2>&1
