#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

zowe zos-files list data-set $ZOWE_USER