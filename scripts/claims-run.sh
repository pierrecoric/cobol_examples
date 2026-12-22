#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

JCL="$ZOWE_USER.JCL(CLAIMSQ)"

spinner() {
    local pid=$1
    local frames='.*oO080Oo*'
    local i=0
    echo "Running job"
    while kill -0 "$pid" 2>/dev/null; do
        printf "\r%s" "${frames:i++%${#frames}:1}"
        sleep 0.05
    done
    printf "\r  Job finished.        \n"
}

    rm 9_CLAIMS/output.txt
    touch 9_CLAIMS/output.txt
    rm 9_CLAIMS/output.json
    touch 9_CLAIMS/output.json

    echo "Enter record id"
    read rid

    tmp=$(mktemp)
    zowe zos-jobs submit data-set "$JCL" --js "RECID=$rid" --wfo --rff jobid --rft string > "$tmp" &
    spinner $!
    jobid=$(cat "$tmp")
    rm "$tmp"

    echo "Job ID: $jobid"
    zowe zos-jobs view spool-file-by-id "$jobid" 103 > 9_CLAIMS/output.txt
    zowe zos-jobs view spool-file-by-id "$jobid" 104 > 9_CLAIMS/output.json
    python3 -m json.tool 9_CLAIMS/output.json > 9_CLAIMS/output.tmp && mv 9_CLAIMS/output.tmp 9_CLAIMS/output.json
    cat 9_CLAIMS/output.txt
    cat 9_CLAIMS/output.json

