#!/bin/bash
#for loop, while loop, until loop
SERVER=("PROD" "TEST" "VISH" "UAT")

for s in "${SERVER[@]}"
do
	echo "Server $((++i)) : $s"
done
