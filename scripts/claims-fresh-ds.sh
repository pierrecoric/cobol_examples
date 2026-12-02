#!/bin/bash

set -a
source "$(dirname "$0")/../.env"
set +a

zowe zos-files delete data-set-vsam $ZOWE_USER.ALLUC --for-sure
zowe zos-files create data-set-vsam $ZOWE_USER.ALLUC --size 1MB --attributes