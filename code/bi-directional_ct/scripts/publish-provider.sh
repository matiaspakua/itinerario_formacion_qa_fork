#!/bin/bash

if [ "${1}" == "" ]; then
  echo "Please specify PACTICIPANT. Example: ./publish.sh provider-postman"
  echo "By default, version will be picked from last commit id. If you want to define a specific version please use: ./publish.sh provider-postman [VERSION]"
  exit 1
fi

PACTICIPANT="${1}"
VERSION="${2}"
if [ "$VERSION" == "" ]; then
  VERSION=$(git rev-parse HEAD)
fi

OAS=$(< provider/oas.yaml base64)
if [ "$OAS" == "" ]; then
  OAS=$(< oas.yaml base64)
fi

BRANCH=$(git name-rev --name-only HEAD)

echo -e "\\n\033[34m ==========> Uploading OAS Provider to Pactflow <==========\n\033[0m"
curl \
  --fail-with-body \
  -X PUT \
  -H "Authorization: Bearer ${PACT_BROKER_TOKEN}" \
  -H "Content-Type: application/json" \
  "${PACT_BROKER_BASE_URL}/contracts/provider/${PACTICIPANT}/version/${VERSION}" \
  -d '{
    "content": "'"$OAS"'",
    "contractType": "oas",
    "contentType": "application/yaml",
    "verificationResults": {
        "success": true,
        "content": "'"$OAS"'",
        "contentType": "application/json",
        "verifier": "postman"
      }
  }' || exit 1


echo -e "\\n\033[34m ==========> Tagging ""$PACTICIPANT"" contract with current BRANCH <========== \n\033[0m"
docker run --rm \
  --platform=linux/amd64 \
  -e PACT_BROKER_BASE_URL \
  -e PACT_BROKER_TOKEN \
  pactfoundation/pact-cli:latest \
  broker create-version-tag \
  --pacticipant "${PACTICIPANT}" \
  --version "${VERSION}" \
  --tag "${BRANCH}"
