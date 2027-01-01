#!/usr/bin/env bash

argPattern='^/[0-9]{1,2}$'
zeroPrefixPattern='^/0[0-9]$'

if [[ $# -ne 1 ]]; then echo "Usage: ${0} /N">&2; exit 1; fi
if [[ ! $1 =~ $argPattern ]]; then echo "Usage: ${0} /N (N is integer)">&2; exit 1; fi
if [[ $1 =~ $zeroPrefixPattern ]]; then echo "Usage: ${0} /N (N should not have 0 as prefix)">&2; exit 1; fi

CIDR=$(( ${1##*/} ))

if [[ CIDR -gt 32 ]]; then echo "Usage: ${0} /N (N is 0 to 32)">&2; exit 1; fi

case "${CIDR}" in
    32)
        printf "%s is one single host\n" "${1}"
        ;;
    31)
        printf "%s is used for a link between two routers\n" "${1}"
        ;;
    *)        
        printf "%s: %d usable hosts\n" "${1}" $(( 2 ** ( 32 - CIDR ) - 2 ))
        ;;
esac

exit 0
