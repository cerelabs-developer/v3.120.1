#!/bin/bash

PIP_PATH="/usr/local/lib/python3.9/site-packages"

echo "Starting RabbitMQ Publisher"
python3 $PIP_PATH/rabbitmq_publisher/RabbitmqPublisher.py
