#!/usr/bin/env bash

. "$(dirname "$0")/../lib.sh"

declare -i problemCount
declare -i scriptCount

if [[ $# -ne "1" ]]; then log_err "Usage: ${0##*/} ${1:-DIR}">&2; exit 1; fi
if [[ ! -d $1 ]]; then log_err "Not a directory: ${1:-DIR}">&2; exit 1; fi

for file in "${1}"/*; do
  if [[ -d $file || ! -e $file ]]; then continue; fi
  
  error=0
  fileName="${file##*/}"
  fileExt="${fileName##*.}"

  if [[ $fileExt != "sh" ]]; then continue; fi
  
  (( scriptCount++ ))
  filePerm="$(stat -c "%a" "${file}")"
  anyonePerm=$(( filePerm % 10 ))

  if [[ ! -x $file ]]; then log_err "FIX ${fileName}: not executable"; (( error++ )); (( problemCount++ )); fi
  if [[ $anyonePerm -ne "5" && $anyonePerm -ne "1" && $anyonePerm -ne "4" && $anyonePerm -ne "0" ]]; then log_err "FIX ${fileName}: anyone can write (${filePerm})"; (( error++ )); (( problemCount++ )); fi

  if [[ $error -ne "0" ]]; then continue; fi

  log_info "OK ${fileName} (${filePerm})"

done

log_info "Checked ${scriptCount:-0} scripts, ${problemCount:-0} problem(s)"

if [[ $problemCount -ne "0" ]]; then
    exit 2;
else
    exit 0;
fi

