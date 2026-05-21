#!/bin/bash

PIP_PATH="/usr/local/lib/python3.9/site-packages"

echo "Starting KMCService"
python3 $PIP_PATH/KMCService/main.py &
echo "Starting KAS"
python3 $PIP_PATH/KAS/main.py &
echo "Starting CMS"
python3 $PIP_PATH/component_management_service/ComponentManagementService.py
 