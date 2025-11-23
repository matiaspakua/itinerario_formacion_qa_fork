#!/bin/bash

echo -e "\\n\033[34m ==========> Convert Postman collection into OAS <========== \n\033[0m"

./bin/postman2openapi ./provider/students.postman_collection.json > ./provider/oas.yaml
