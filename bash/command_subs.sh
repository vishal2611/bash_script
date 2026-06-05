#!/bin/bash
DATE=$(date)
CURR_DIR=$(pwd)
TXT_FILE=$(find. –name “*.txt” | wc –l)

echo “----------------------------------------------- “
echo $DATE
echo $CURR_DIR
echo $TXT_FILE

