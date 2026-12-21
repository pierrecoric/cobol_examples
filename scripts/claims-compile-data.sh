#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

JCL="$ZOWE_USER.JCL(UCCMPLJ)"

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
    
    tmp=$(mktemp)
    zowe zos-jobs submit data-set "$JCL" --wfo --rff jobid --rft string > "$tmp" &
    spinner $!
    jobid=$(cat "$tmp")
    rm "$tmp"

    echo "Job ID: $jobid"
    zowe zos-jobs view spool-file-by-id "$jobid" 107 > 9_CLAIMS/output.txt
    cat 9_CLAIMS/output.txt
