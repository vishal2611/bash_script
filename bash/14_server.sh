#!/bin/bash
read -p "Enter your port number: " port
if [[ $port -ge 1 && $port -le 65535 ]]
then
   echo "Server port $port is valid."
else 
   echo "Server port $port is not valid."
fi
