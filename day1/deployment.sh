#!/bin/bash
set -e
cd backend
docker build -t backend:v1 .
cd ../frontend
docker build -t frontend:v1 .
cd ../nginx
docker build -t nginx:v1 .
cd ../
kubectl apply -f back_deployment.yml
kubectl apply -f front_deployment.yml
kubectl apply -f ws_deployment.yml
kubectl apply -f ingress.yml