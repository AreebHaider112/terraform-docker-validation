# Terraform & Docker Infrastructure Validation

## Selected Option
Option 4: Automated Infrastructure Validation.

## Project Overview
This project uses Terraform to deploy two Docker containers on a custom Docker network. Nginx hosts a custom HTML webpage, while Alpine Linux acts as an automated test client.

## Industry Application
This project demonstrates automated infrastructure validation, which is commonly used in DevOps and CI/CD pipelines to verify that deployed services are accessible and functioning correctly.

## Infrastructure
- Nginx container: web
- Alpine container: test-client
- Docker network: iac-validation-net
- Read-only bind mount: index.html

## Prerequisites
- Terraform
- Docker Desktop
- Git

## Deployment

    export DOCKER_HOST="$(docker context inspect --format '{{.Endpoints.docker.Host}}')"
    terraform init
    terraform fmt
    terraform validate
    terraform plan
    terraform apply

## Verification

    docker ps
    docker network inspect iac-validation-net
    docker exec test-client wget -qO- http://web
    docker inspect web --format '{{json .Mounts}}'
    ./test.sh
    echo "Exit code: $?"

The automated test verifies container-to-container HTTP communication and checks for the IAC_VALIDATION_OK marker in the custom webpage. It returns exit code 0 on success and a nonzero code on failure.

## Lifecycle Validation

    terraform plan

The second plan should report no changes.

## Cleanup

    terraform destroy
