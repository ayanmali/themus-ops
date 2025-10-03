#!/bin/bash

kubectl delete -R -f manifests
# kubectl delete deployment themus-java
# kubectl delete deployment themus-py
# kubectl delete deployment themus-frontend

# kubectl delete service themus-java-service
# kubectl delete service themus-py-service
# kubectl delete service themus-frontend-service

# kubectl delete hpa themus-java-hpa
# kubectl delete hpa themus-py-hpa

# kubectl delete ingress themus-ingress