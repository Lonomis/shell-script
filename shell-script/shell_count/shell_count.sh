#!/usr/bin/env bash

numArgs="$#"
file="${1:-/etc/passwd}"

if [[ ! -f $file ]]; then echo 'Not a file: ${file}'>&2; exit 1; fi

printf "==================================\n"
printf "\tShell Count\n"
printf "==================================\n"
cut -d ':' -f 7 < "${file}" | sort | uniq -c | sort -rn
printf "==================================\n"
printf "\tBash Owner\n"
printf "==================================\n"
grep -E "bash$" "${file}" | cut -d ":" -f 1
printf "==================================\n"


exit 0;
