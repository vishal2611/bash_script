#!/bin/bash
read -p "Enter the HTTP status code: " code
if [ $code -eq 200 ]
then 
   echo "HTTP status code $code is success."
else 
   echo "HTTP status code $code is not success."
fi
