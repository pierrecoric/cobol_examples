#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

#The different sets that we need:
#1.Age
#2.Ethnicity
#3.Industry
#4.Race
#5.Sex

#URLs of the different files:
URLAGE="https://data.mo.gov/api/v3/views/5tqh-2x4m/export.csv?accessType=DOWNLOAD"
URLETH="https://data.mo.gov/api/v3/views/xm42-6a8n/export.csv?accessType=DOWNLOAD"
URLIND="https://data.mo.gov/api/v3/views/cj66-t7xq/export.csv?accessType=DOWNLOAD"
URLRAC="https://data.mo.gov/api/v3/views/cq57-7qrb/export.csv?accessType=DOWNLOAD"
URLSEX="https://data.mo.gov/api/v3/views/4v5t-4kqk/export.csv?accessType=DOWNLOAD"

#Names of local files:
LOCAGE="9_CLAIMS/inputs/claims_by_age.csv"
LOCETH="9_CLAIMS/inputs/claims_by_ethnicity.csv"
LOCIND="9_CLAIMS/inputs/claims_by_industry.csv"
LOCRAC="9_CLAIMS/inputs/claims_by_race.csv"
LOCSEX="9_CLAIMS/inputs/claims_by_sex.csv"


#Variables to hold the different sets names.
DSAGE="$ZOWE_USER.UCAGE.CSV"
DSETH="$ZOWE_USER.UCETH.CSV"
DSIND="$ZOWE_USER.UCIND.CSV"
DSRAC="$ZOWE_USER.UCRAC.CSV"
DSSEX="$ZOWE_USER.UCSEX.CSV"

printf "Populate the unemployment claims files? (y/n) \n"
read ans

if [ "$ans" = "y" ]; then

    printf "populating...\n\n"
    printf "removing old files\n\n"

    rm -f "$LOCAGE" "$LOCETH" "$LOCIND" "$LOCRAC" "$LOCSEX"

    printf "downloading files\n"
    printf "by age\n\n"
    touch "$LOCAGE"
    curl -fL "$URLAGE" -o "$LOCAGE" || { printf "Download of $LOCAGE failed\n"; exit 1; }

    printf "by ethnicity\n"
    touch "$LOCETH"
    curl -fL "$URLETH" -o "$LOCETH" || { printf "Download of $LOCETH failed\n"; exit 1; }

    printf "by industry\n"
    touch "$LOCIND"
    curl -fL "$URLIND" -o "$LOCIND" || { printf "Download of $LOCIND failed\n"; exit 1; }

    printf "by race\n"
    touch "$LOCRAC"
    curl -fL "$URLRAC" -o "$LOCRAC" || { printf "Download of $LOCRAC failed\n"; exit 1; }

    printf "by gender\n"
    touch "$LOCSEX"
    curl -fL "$URLSEX" -o "$LOCSEX" || { printf "Download of $LOCSEX failed\n"; exit 1; }

    printf "deleting old data sets.\n\n"

    zowe zos-files delete data-set -f "$DSAGE"
    zowe zos-files delete data-set -f "$DSETH"
    zowe zos-files delete data-set -f "$DSIND"
    zowe zos-files delete data-set -f "$DSRAC"
    zowe zos-files delete data-set -f "$DSSEX"

    printf "creating data sets.\n\n"

    #Track = 56,664 bytes. Block = a block of records. With this block size, two blocks of 186 records of 150 bytes can fit on one track. (which is enough) 
    zowe zos-files create data-set-sequential "$DSAGE" --record-format FB --record-length 150 --block-size 27900 --size 1TRK
    zowe zos-files create data-set-sequential "$DSETH" --record-format FB --record-length 150 --block-size 27900 --size 1TRK
    zowe zos-files create data-set-sequential "$DSIND" --record-format FB --record-length 195 --block-size 27885 --size 1TRK
    zowe zos-files create data-set-sequential "$DSRAC" --record-format FB --record-length 150 --block-size 27900 --size 1TRK
    zowe zos-files create data-set-sequential "$DSSEX" --record-format FB --record-length 150 --block-size 27900 --size 1TRK

    #temporary file, we upload the csv files without the headers this time.
    tmp=$(mktemp)

    tail -n +2 "9_CLAIMS/inputs/claims_by_age.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$DSAGE"

    tail -n +2 "9_CLAIMS/inputs/claims_by_ethnicity.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$DSETH"

    tail -n +2 "$LOCIND" > "$tmp"
    zowe files ul ftds "$tmp" "$DSIND"

    tail -n +2 "9_CLAIMS/inputs/claims_by_race.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$DSRAC"

    tail -n +2 "9_CLAIMS/inputs/claims_by_sex.csv" > "$tmp"
    zowe files ul ftds "$tmp" "$DSSEX"

    rm "$tmp"

elif [ "$ans" = "n" ]; then
    printf "oh, ok.\n"
else
    printf "invalid input.\n"
fi

