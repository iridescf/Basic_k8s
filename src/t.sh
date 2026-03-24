#!/bin/bash

time_start=$(date +%s)
kubectl apply -f ./part_2/1_services.yml
kubectl rollout status deployment/loyalty-service
time_end=$(date +%s)
duration=$((time_end-time_start))
echo "Время выполнения сек: $duration"

# time {
#     kubectl apply -f ./part_2/1_services.yml
#     kubectl rollout status deployment/loyalty-service
# }