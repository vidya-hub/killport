#!/bin/bash

# killport - Kill process running on a specific port
# Usage: killport <port_number>

if [ -z "$1" ]; then
    echo "Usage: killport <port_number>"
    echo "Example: killport 3000"
    exit 1
fi

PORT=$1

# Validate port number
if ! [[ "$PORT" =~ ^[0-9]+$ ]] || [ "$PORT" -lt 1 ] || [ "$PORT" -gt 65535 ]; then
    echo "Error: Invalid port number. Please provide a port between 1 and 65535."
    exit 1
fi

# Find process ID using the port
PID=$(lsof -ti :$PORT)

if [ -z "$PID" ]; then
    echo "No process found running on port $PORT"
    exit 0
fi

# Display process information
echo "Found process(es) on port $PORT:"
lsof -i :$PORT

# Kill the process
echo ""
echo "Killing process(es): $PID"
kill -9 $PID

if [ $? -eq 0 ]; then
    echo "Successfully killed process(es) on port $PORT"
else
    echo "Failed to kill process(es). You may need to run with sudo."
    exit 1
fi
