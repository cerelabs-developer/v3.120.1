#!/bin/bash

# List of collections as plain JSON strings
collections=(
    '"CollectionName":"Cere Labs","Input":{"vectors":{"size":1536,"distance":"Dot"}}'
    '"CollectionName":"Question_And_Answer_Conversation","Input":{"vectors":{"size":1536,"distance":"Dot"}}'
)

# Base URL
BASE_URL="http://localhost:50305/collections"

# Function to send the PUT request
send_request() {
    for collection in "${collections[@]}"; do
        # Extract CollectionName from the collection JSON
        CollectionName=$(echo "$collection" | grep -oP '"CollectionName":"\K[^"]+')
        echo "CollectionName: ${CollectionName}"
        # Extract Input data manually
        Input=$(echo "$collection" | grep -oP '"Input":\{.*\}' | sed 's/"Input"://')

        # URL encode the CollectionName
        CollectionName=$(echo "$CollectionName" | sed 's/ /%20/g')

        # Form the URL
        url="${BASE_URL}/${CollectionName}"

        echo "CollectionName: ${CollectionName}"
        echo "Input: ${Input}"
        echo "url: ${url}"
        # Send the PUT request using curl
        response=$(curl -s -w "%{http_code}" -o /dev/null -X PUT -H "Content-Type: application/json" -d "${Input}" "${url}")

        # Print the response status
        if [ "${response}" -eq 200 ]; then
            echo "Request to ${url} was successful."
        else
            echo "Request to ${url} failed with status code: ${response}."
        fi
    done
}

# Execute the function
send_request
