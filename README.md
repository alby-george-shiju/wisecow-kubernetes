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
