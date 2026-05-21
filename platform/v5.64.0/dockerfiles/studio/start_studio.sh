#!/bin/bash

echo "Starting Tomcat..."
catalina.sh run &

TOMCAT_PID=$!

echo "Waiting for Tomcat to start..."
until curl -sf http://localhost:8080/Studio/ >/dev/null; do
  sleep 5
done

echo "Tomcat is up. Starting Python bot..."
python3 /usr/local/lib/python3.8/dist-packages/run_bot/RunBot.py &

wait $TOMCAT_PID



