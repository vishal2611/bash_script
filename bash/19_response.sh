#1/bin/bash
read -p "Enter the server response time : " tm
if [ $tm -gt 200 ]
then
   echo "Server response time is slow."
else
   echo "Serer response time is good."
fi
