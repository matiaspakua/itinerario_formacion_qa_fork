#!/bin/bash

echo
if [ "${1}" == "" ] || [ "${2}" == "" ]; then
  echo "Please specify PACTICIPANT and ENVIRONMENT. Example: ./can-i-deploy.sh provider-poc production"
  exit 1
fi

PACTICIPANT="${1}"
ENVIRONMENT="${2}"

echo -e "\\n\033[34m ==========> Check viability of the ""$PACTICIPANT"" deployment (can-i-deploy) <==========\n\033[0m"

docker run --rm \
  --platform=linux/amd64 \
  -e PACT_BROKER_BASE_URL \
  -e PACT_BROKER_TOKEN \
  pactfoundation/pact-cli:latest \
  broker can-i-deploy \
  --pacticipant "$PACTICIPANT" \
  --to-environment "$ENVIRONMENT" \
  --latest
