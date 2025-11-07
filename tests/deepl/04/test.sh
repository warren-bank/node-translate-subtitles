#!/usr/bin/env bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# declare variables "DEEPL_TRANSLATE_API_KEY" and "DEEPL_TRANSLATE_API_URL"
source "${DIR}/../../DEEPL_TRANSLATE_API_CREDENTIALS.sh"

input_tpl="${DIR}/../../data/input"
input_dir="${DIR}/1-input"

function scaffold_input_dir {
  [ -d "$input_dir" ] && rm -rf "$input_dir"
  mkdir -p "$input_dir"
  cp "${input_tpl}/file.srt" "${input_dir}/file.srt"
  cp "${input_tpl}/file.vtt" "${input_dir}/file.vtt"
}

function translate-subtitles {
  node "${DIR}/../../../bin/translate-subtitles.js" -s 'deepl' "$@"
}

scaffold_input_dir

input_path="$input_dir"
output_path="${DIR}/2-output"
log_file="${output_path}/test.log"

[ -d "$output_path" ] && rm -rf "$output_path"
mkdir -p "$output_path"

translate-subtitles -i 'en' -o 'es' -I "$input_path" -O "$output_path" --nr --nb -d >"$log_file" 2>&1
