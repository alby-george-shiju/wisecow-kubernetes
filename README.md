# Wisecow on Kubernetes

Containerization and Kubernetes deployment of the
[Wisecow](https://github.com/nyrahul/wisecow) application, with TLS and CI/CD.

## Technologies
Fedora Linux, Docker, Kubernetes (Minikube), NGINX Ingress,
GitHub Actions, Docker Hub

## Pipeline
Push to main → build image → push to Docker Hub →
self-hosted runner updates the Kubernetes Deployment

## Run locally
    git clone https://github.com/alby-george-shiju/wisecow-kubernetes.git
    cd wisecow-kubernetes
    minikube start --driver=docker
    minikube addons enable ingress
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout tls.key -out tls.crt -subj "/CN=wisecow.local" -addext "subjectAltName=DNS:wisecow.local"
    kubectl create secret tls wisecow-tls --cert=tls.crt --key=tls.key
    kubectl apply -f k8s/

Add the output of `minikube ip` to /etc/hosts as `<ip> wisecow.local`, then:

    curl -k https://wisecow.local

The certificate is self-signed, so browsers show a warning.


## Screenshots


### CI/CD pipeline
<img width="1920" height="997" alt="Screenshot_20261223_131158" src="https://github.com/user-attachments/assets/9c0449d5-f337-4d36-beb1-e5181619a2b0" />

### Kubernetes resources and HTTPS test
<img width="1044" height="440" alt="Screenshot_20261223_131300" src="https://github.com/user-attachments/assets/68e7b425-b6f0-46a5-8700-316c14c83072" />

### Application in the browser
<img width="1920" height="999" alt="Screenshot_20261223_131342" src="https://github.com/user-attachments/assets/890672ee-d842-4003-9029-7cf350985175" />

## Problem Statement 2: Scripts
    ./scripts/system_health.sh        # CPU, memory, disk and process alerts
    ./scripts/app_health.sh [URL]     # UP or DOWN from the HTTP status code

### Health check script output
<img width="1920" height="333" alt="Screenshot_20261223_154001" src="https://github.com/user-attachments/assets/0e3c495b-5b5b-47c8-a276-3e624d9fb93b" />

