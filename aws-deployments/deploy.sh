#!/bin/bash
set -e

PEM_KEY=$HOME/aws-deployments/auto.pem
ZIP_FILE=$HOME/aws-deployments/lms_app.zip
SCRIPTS_DIR="$(dirname "$0")"

read -p "Enter your EC2 Public IP : " SERVER_IP
[ -z "$SERVER_IP" ] && echo "IP REQUIRED ❌" && exit 1

for phase in phases/01_upload.sh phases/02_install.sh phases/03_unzip_env.sh phases/04_gunicorn.sh phases/05_nginx.sh ; do
[ ! -f "$SCRIPTS_DIR/$phase" ] && echo "Scripts Not found ❌ : $SCRIPTS_DIR/$phase" && exit 1

done
echo "PEM_KEY=$PEM_KEY"
echo "ZIP_FILE=$ZIP_FILE"
echo "SERVER_IP=$SERVER_IP"
echo "SCRIPTS_DIR=$SCRIPTS_DIR"
echo "All files are Okay ✅"

echo "Calling Upload.sh script for uploading all phases to server ..."

bash phases/01_upload.sh "$PEM_KEY" "$ZIP_FILE" "$SERVER_IP" "$SCRIPTS_DIR"

echo "Phase-1 Completed ✅"

echo "Running all phases on server for Auto Deployment"
ssh -q -T -i "$PEM_KEY" -o StrictHostKeyChecking=no "ubuntu@$SERVER_IP" << REMOTE
export SERVER_IP="$SERVER_IP"

set -e

bash /home/ubuntu/deploy/02_install.sh
echo "Phase - 2 Completed ✅"

bash /home/ubuntu/deploy/03_unzip_env.sh
echo "Phase - 3 Completed ✅"

bash /home/ubuntu/deploy/04_gunicorn.sh
echo "Phase - 4 Completed ✅"

bash /home/ubuntu/deploy/05_nginx.sh
echo "Phase - 5 Completed ✅"

echo ""
echo "Deployment Completed"
echo "Application URL:"
echo "http://$SERVER_IP"

sleep 3

if command -v explorer.exe >/dev/null 2>&1; then
    explorer.exe "http://$SERVER_IP"
fi
REMOTE

