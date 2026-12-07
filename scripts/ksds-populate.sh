#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

#The different files:
INPUT1="10_KSDS/input_1.csv"
INPUT2="10_KSDS/input_2.csv"

#Variables to hold the different sets names.
TESTA="$ZOWE_USER.TESTA.CSV"
TESTB="$ZOWE_USER.TESTB.CSV"

printf "Create ds for test? (y/n) \n"
read ans

if [ "$ans" = "y" ]; then

    printf "populating...\n\n"

    zowe zos-files delete data-set -f "$TESTA"
    zowe zos-files delete data-set -f "$TESTB"

    printf "creating data sets.\n\n"

    #Track = 56,664 bytes. Block = a block of records. With this block size, two blocks of 186 records of 150 bytes can fit on one track. (which is enough) 
    zowe zos-files create data-set-sequential "$TESTA" --record-format FB --record-length 80 --block-size 8000 --size 1TRK
    zowe zos-files create data-set-sequential "$TESTB" --record-format FB --record-length 80 --block-size 8000 --size 1TRK

    #temporary file, we upload the csv files without the headers this time.
    tmp=$(mktemp)

    tail -n +2 "10_KSDS/input_1.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$TESTA"

    tail -n +2 "10_KSDS/input_2.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$TESTB"

    rm "$tmp"

elif [ "$ans" = "n" ]; then
    printf "oh, ok.\n"
else
    printf "invalid input.\n"
fi
