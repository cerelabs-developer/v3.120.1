#!/bin/bash

VALUE="{\"platform_initializer_status\":true}"
SLEEP=5
RETRY=5
RETRYMINUSONE=4
for ((i = 0 ; i < "$RETRY" ; i++)); do
  TEMP=$(curl http://dtect-knowledge-services:9516/kas/health/get_platform_initializer_status)
  if [[ "$TEMP" == "$VALUE" ]]; then
    break
  fi
  if [[ "$i" == "$RETRYMINUSONE" ]]; then
    echo "Healthcheck Failed $RETRY times, exiting"
    exit 1
  
  fi
  echo "Healthcheck Failed, Retrying in $SLEEP seconds."
  sleep "$SLEEP"
done
  
>&2 echo "Bot is up - executing command"
exec "$(python3 /usr/local/lib/python3.9/site-packages/orchestration_engine/OrchestrationEngine.py)"
