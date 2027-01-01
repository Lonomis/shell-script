#!/usr/bin/env bash

argPattern="^/[0-9]{1,2}$"
zeroPrefixPattern="^/0[0-9]$"

if [[ $# -ne "1" ]]; then echo "Usage: ${0} /N">&2; exit 1; fi
if [[ ! $1 =~ $argPattern ]]; then echo "Usage: ${0} /N (N is integer)">&2; exit 1; fi
if [[ $1 =~ $zeroPrefixPattern ]]; then echo "Usage: ${0} /N (No zero prefix)">&2; exit 1; fi

CIDR=$(( ${1##*/} ))

if [[ $CIDR -lt 24 || $CIDR -gt 30 ]]; then echo "Usage: ${0} /N (N is 24 to 30)">&2; exit 1; fi

groupSize=$(( 2 ** ( 32 - CIDR ) ))
noOfSubnet=$(( 256 / groupSize ))

round=0

while (( round < noOfSubnet )); do
    octet=$(( round * groupSize ))
    broadcast=$(( octet + ( groupSize - 1 ) ))
    firstIP=$(( octet + 1 ))
    lastIP=$(( broadcast - 1 ))
    networkID="192.168.1.${octet}${1}"
    
    printf "%-18s\thosts .%-3d-.%-3d\tbroadcast .%-3d\n" "${networkID}" "${firstIP}" "${lastIP}" "${broadcast}"

    (( round++ ))
done

exit 0
