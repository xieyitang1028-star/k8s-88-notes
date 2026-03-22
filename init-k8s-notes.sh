#!/bin/bash
# K8s 88-Note Learning Repo - Directory Init Script
# Run this in the root of your cloned k8s-notes repo

# Part 1: Basics (01-10)
PART1="part1-basics"
for dir in \
  "01-overview" \
  "02-architecture" \
  "03-etcd" \
  "04-apiserver" \
  "05-controller-manager" \
  "06-scheduler" \
  "07-kubelet" \
  "08-kube-proxy" \
  "09-kubeadm-deploy" \
  "10-kubectl"
do
  mkdir -p "$PART1/$dir"
  touch "$PART1/$dir/README.md"
done

# Part 2: Core Resources (11-30)
PART2="part2-core-resources"
for dir in \
  "11-pod-basics" \
  "12-pod-lifecycle" \
  "13-pod-probes" \
  "14-pod-resources" \
  "15-replicaset" \
  "16-deployment" \
  "17-statefulset" \
  "18-daemonset" \
  "19-job-cronjob" \
  "20-service-basics" \
  "21-service-advanced" \
  "22-endpoints-endpointslice" \
  "23-ingress" \
  "24-ingress-controller" \
  "25-configmap" \
  "26-secret" \
  "27-namespace" \
  "28-label-annotation-finalizer" \
  "29-pv-pvc" \
  "30-storageclass"
do
  mkdir -p "$PART2/$dir"
  touch "$PART2/$dir/README.md"
done

echo "✅ Done. 30 directories created."