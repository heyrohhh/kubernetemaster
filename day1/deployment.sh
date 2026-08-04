#!/bin/bash
# set -e
# cd backend
# docker build -t backend:v1 .
# cd frontend
# docker build -t heyrohhh/frontend:v1 .
# cd  ../
 cd nginx
 docker build -t nginx:v5 .
 cd ../

# docker stop 3d3d23853201  
# docker stop 3f7543097229
# docker stop 3f435ba42406 f85adca96713

# docker tag backend:v1 heyrohhh/backend:v1
# docker tag forntend:v1 heyrohh/frontend:v1
# docker tag nginx:v1 heyrohh/nginx:v1

# docker push heyrohhh/backend:v1
# docker   push   heyrohhh/frontend:v1
 docker push heyrohhh/nginx:v5


#ubectl apply -f back_deployment.yml
#ubectl apply -f front_deployment.yml
kubectl apply -f ws_deployment.yml
#ubectl apply -f ingress.yml