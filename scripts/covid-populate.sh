#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

DS="$ZOWE_USER.COVID.CSV"

echo "Hello, this is my answer to the covid challenge."
echo "Do you wish to populate the files for the covid challenge? (y/n)"

read ans

if [ "$ans" = "y" ]; then
    echo "oh, nice"
    rm 8_COVID/output.txt
    touch 8_COVID/output.txt
    zowe zos-files delete data-set -f "$DS"
    zowe zos-files create data-set-sequential "$DS" --record-format FB --record-length 150 --block-size 27900 --size 1TRK
    zowe files ul ftds "8_COVID/covidReport.csv" "$DS"

elif [ "$ans" = "n" ]; then
    echo "oh, ok!"
else
    echo "???"
fi