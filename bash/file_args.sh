#!/bin/bash
#file arguments. Bash file.sh aman 23 Noida

NAME=$1
AGE=$2
ADDRESS=$3
FILE=$4

echo “---------------------------------------------------------“

echo “Name : $NAME”
echo “Address : $ADDRESS”
echo “Age : $AGE”
echo “File : $FILE”
echo “Running $FILE”
chmod 777 $FILE
bash $FILE

