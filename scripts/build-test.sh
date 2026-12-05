#!/usr/bin/env bash

DATE=$(date +%s)

docker build -t piv-proxy:build-test-"$DATE" .

trivy image piv-proxy:build-test-"$DATE" --ignore-unfixed --scanners vuln --skip-version-check --output trivy.txt

cat trivy.txt

docker image rm piv-proxy:build-test-"$DATE"
