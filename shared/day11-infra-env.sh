#!/bin/bash
# Shared environment variables for Day 11 AKS infrastructure demo.
# Source this file from both provisioning and teardown scripts to avoid
# duplicating these values.

REGION="westus"
RGP="day11-demo-rg"
CLUSTER_NAME="day11-demo-cluster"
ACR_NAME="day11demoacr"
SQLSERVER="day11-demo-sqlserver"
DB="mhcdb"
