#!/bin/bash

gcloud container node-pools create pool-v2 \
--cluster=themus-cluster \
--disk-size=50 \
--disk-type=pd-balanced \
--num-nodes=8 \
--zone=us-central1-c \
--enable-autoscaling \
--min-nodes "0" \
--max-nodes "8" \
--location-policy "BALANCED" \
--enable-private-nodes \
--enable-autoupgrade \
--enable-autorepair \
--max-surge-upgrade 1 \
--max-unavailable-upgrade 1 \
--shielded-integrity-monitoring \
--no-shielded-secure-boot