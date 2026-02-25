#!/bin/bash

# Find or start test container by matching pattern: {service-name}-test-{service-name}-run-{identifier}
# Example: my-service-test-my-service-run-879dca65797d

set -e

SERVICE_NAME="${1:-my-service}"
CONTAINER_PATTERN="^${SERVICE_NAME}-test-${SERVICE_NAME}-run-[a-f0-9]{12}$"

# Find running test container
find_container() {
  docker ps --format "table {{.Names}}" | grep -E "$CONTAINER_PATTERN" | head -1
}

# Attempt to find test container
CONTAINER_NAME=$(find_container)

# If not found, start the test container
if [ -z "$CONTAINER_NAME" ]; then
  echo "Container not found. Starting test container..." >&2
  npm run docker:test:watch &
  sleep 5
  
  CONTAINER_NAME=$(find_container)
  if [ -z "$CONTAINER_NAME" ]; then
    echo "Error: Failed to start test container for service '${SERVICE_NAME}'" >&2
    exit 1
  fi
fi

echo "$CONTAINER_NAME"