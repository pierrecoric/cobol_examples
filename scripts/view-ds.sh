#!bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

NAME="$1"

: "${NAME:?Usage: npm run view-ds --NAME}"

zowe zos-files view data-set "$ZOWE_USER.$NAME"
