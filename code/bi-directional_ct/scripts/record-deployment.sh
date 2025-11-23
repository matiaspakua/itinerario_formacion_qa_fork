#!/bin/bash

echo
if [ "${1}" == "" ] || [ "${2}" == "" ]; then
  echo "Please specify PACTICIPANT, ENVIRONMENT. Example: ./record-deployment.sh provider-postman production"
  echo "By default, version will be picked from last commit id. If you want to define a specific version please use: ./record-deployment.sh provider-postman production [VERSION]"
  exit 1
fi

PACTICIPANT="${1}"
ENVIRONMENT="${2}"

VERSION="${3}"
if [ "$VERSION" == "" ];
then
  VERSION=$(git rev-parse HEAD)
fi

echo -e "\\n\033[34m ==========> Record deployment of new ""$PACTICIPANT"" version in a new environment <==========\n\033[0m"

docker run --rm \
  --platform=linux/amd64 \
  -e PACT_BROKER_BASE_URL \
  -e PACT_BROKER_TOKEN \
  pactfoundation/pact-cli:latest \
  broker record-deployment \
  --pacticipant "$PACTICIPANT" \
  --environment "$ENVIRONMENT" \
  --version "$VERSION"
