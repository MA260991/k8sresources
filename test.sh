#!/bin/bash

# create steps
kubectl -n mala apply -f myconfigmap.yaml 
kubectl -n mala create -f myconfigmap.yaml

# verify steps
kubectl -n mala get cm  | grep myconfigmap
kubectl -n mala describe cm myconfigmap


# delete steps
kubectl -n mala delete -f myconfigmap.yaml

# username: k8s-admin
# access_level: "1"
# APP_NAME: "my-first-k8s-app"
# APP_ENV: "development"
# APP_COLOR: "blue"
# MAX_USERS: "50"
# WELCOME_MESSAGE: "Hello from Kubernetes ConfigMap!"

