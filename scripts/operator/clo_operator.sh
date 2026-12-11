#!/bin/bash
set -euo pipefail

echo 'Creating ocp_cluster_logging_vars.yml'

rm -rf ~/.ansible
ansible all -m setup -a 'gather_subset=!all'

cd ${WORKSPACE}/ocp4-playbooks-extras

cp examples/ocp_cluster_logging_vars.yml ocp_cluster_logging_vars.yml

# Core Cluster Logging Flags
sed -i "s|ocp_cluster_logging:.*$|ocp_cluster_logging: ${OCP_CLUSTER_LOGGING:-true}|g" ocp_cluster_logging_vars.yml
sed -i "s|cluster_log_forwarder:.*$|cluster_log_forwarder: ${CLUSTER_LOG_FORWARDER:-true}|g" ocp_cluster_logging_vars.yml
sed -i "s|log_enable_global_secret:.*$|log_enable_global_secret: ${LOG_ENABLE_GLOBAL_SECRET:-false}|g" ocp_cluster_logging_vars.yml

# Subscription Channels
sed -i "s|cluster_logging_channel:.*$|cluster_logging_channel: \"${CLUSTER_LOGGING_CHANNEL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|elastic_search_channel:.*$|elastic_search_channel: \"${ELASTIC_SEARCH_CHANNEL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|loki_channel:.*$|loki_channel: \"${LOKI_CHANNEL:-}\"|g" ocp_cluster_logging_vars.yml

# Catalog Source Images
sed -i "s|elasticsearch_clf_cs:.*$|elasticsearch_clf_cs: \"${ELASTICSEARCH_CLF_CS:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|clusterlogging_clf_cs:.*$|clusterlogging_clf_cs: \"${CLO_CATALOGSOURCE_IMAGE:-${CLUSTERLOGGING_CLF_CS:-}}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|loki_clf_cs:.*$|loki_clf_cs: \"${LOKI_CLF_CS:-}\"|g" ocp_cluster_logging_vars.yml

# General & Path Settings
sed -i "s|log_label:.*$|log_label: \"${LOG_LABEL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|manifest_dir_path:.*$|manifest_dir_path: \"${MANIFEST_DIR_PATH:-/tmp/logging/files}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|log_dir_path:.*$|log_dir_path: \"${LOG_DIR_PATH:-/tmp/logging/files/clf_logs}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|kibana_ldap_validation:.*$|kibana_ldap_validation: ${KIBANA_LDAP_VALIDATION:-false}|g" ocp_cluster_logging_vars.yml
sed -i "s|log_collector_type:.*$|log_collector_type: \"${LOG_COLLECTOR_TYPE:-vector}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|enable_logging_uiplugin:.*$|enable_logging_uiplugin: ${ENABLE_LOGGING_UIPLUGIN:-false}|g" ocp_cluster_logging_vars.yml
sed -i "s|clf_clean_up:.*$|clf_clean_up: ${CLF_CLEAN_UP:-false}|g" ocp_cluster_logging_vars.yml

# External Sinks & URLs
sed -i "s|elasticsearch_url:.*$|elasticsearch_url: \"${ELASTICSEARCH_URL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|syslog_url:.*$|syslog_url: \"${SYSLOG_URL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|fluentd_url:.*$|fluentd_url: \"${FLUENTD_URL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|kafka_url:.*$|kafka_url: \"${KAFKA_URL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|kafka_path:.*$|kafka_path: \"${KAFKA_PATH:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|loki_url:.*$|loki_url: \"${LOKI_URL:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|cloudwatch_secret:.*$|cloudwatch_secret: \"${CLOUDWATCH_SECRET:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|aws_region:.*$|aws_region: \"${AWS_REGION:-}\"|g" ocp_cluster_logging_vars.yml

# CloudWatch Secret Content
sed -i "s|logging_cw_access_key_id:.*$|logging_cw_access_key_id: \"${LOGGING_CW_ACCESS_KEY_ID:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_cw_secret_access_key:.*$|logging_cw_secret_access_key: \"${LOGGING_CW_SECRET_ACCESS_KEY:-}\"|g" ocp_cluster_logging_vars.yml

# LokiStack Storage Configuration (CLO >= 5.9)
sed -i "s|logging_loki_storage_endpoint:.*$|logging_loki_storage_endpoint: \"${LOGGING_LOKI_STORAGE_ENDPOINT:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_loki_storage_region:.*$|logging_loki_storage_region: \"${LOGGING_LOKI_STORAGE_REGION:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_loki_storage_bucket:.*$|logging_loki_storage_bucket: \"${LOGGING_LOKI_STORAGE_BUCKET:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_loki_access_key_id:.*$|logging_loki_access_key_id: \"${LOGGING_LOKI_ACCESS_KEY_ID:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_loki_access_key_secret:.*$|logging_loki_access_key_secret: \"${LOGGING_LOKI_ACCESS_KEY_SECRET:-}\"|g" ocp_cluster_logging_vars.yml

# NFS Storage Class Setup Script
sed -i "s|logging_nfs_setup_script:.*$|logging_nfs_setup_script: \"${LOGGING_NFS_SETUP_SCRIPT:-/usr/local/bin/nfs-provisioner-setup.sh}\"|g" ocp_cluster_logging_vars.yml

# Cluster Pull Secret Additions
sed -i "s|logging_art_images_auth:.*$|logging_art_images_auth: \"${LOGGING_ART_IMAGES_AUTH:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_stage_registry_user:.*$|logging_stage_registry_user: \"${LOGGING_STAGE_REGISTRY_USER:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_stage_registry_token:.*$|logging_stage_registry_token: \"${LOGGING_STAGE_REGISTRY_TOKEN:-}\"|g" ocp_cluster_logging_vars.yml

# External VMs IP Configuration
sed -i "s|logging_syslog_vm_ip:.*$|logging_syslog_vm_ip: \"${LOGGING_SYSLOG_VM_IP:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|logging_kafka_vm_ip:.*$|logging_kafka_vm_ip: \"${LOGGING_KAFKA_VM_IP:-}\"|g" ocp_cluster_logging_vars.yml

# Google Cloud Logging Configuration
sed -i "s|gcp_project_id:.*$|gcp_project_id: \"${GCP_PROJECT_ID:-}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|gcp_log_id_prefix:.*$|gcp_log_id_prefix: \"${GCP_LOG_ID_PREFIX:-aosqe-logging}\"|g" ocp_cluster_logging_vars.yml
sed -i "s|gcp_log_wait_minutes:.*$|gcp_log_wait_minutes: ${GCP_LOG_WAIT_MINUTES:-2}|g" ocp_cluster_logging_vars.yml

# If GCP service account JSON is provided, update it safely
if [ -n "${GCP_SERVICE_ACCOUNT_JSON:-}" ]; then
  python3 -c '
import os, sys, re
json_content = os.environ.get("GCP_SERVICE_ACCOUNT_JSON", "")
with open("ocp_cluster_logging_vars.yml", "r") as f:
    content = f.read()
content = re.sub(r"gcp_service_account_json:.*$", f"gcp_service_account_json: >-\n  {json_content}", content, flags=re.MULTILINE)
with open("ocp_cluster_logging_vars.yml", "w") as f:
    f.write(content)
'
fi

cat ocp_cluster_logging_vars.yml

# Inventory Details
cp examples/inventory ./clo_inventory
sed -i "s|localhost|${BASTION_IP}|g" clo_inventory
sed -i 's/ansible_connection=local/ansible_connection=ssh/g' clo_inventory
sed -i "s|ssh|ssh ansible_ssh_private_key_file=${WORKSPACE}/deploy/id_rsa|g" clo_inventory

cat clo_inventory
cat ansible.cfg

export GITHUB_USERNAME="${GITHUB_USER:-}"
export GITHUB_ACCESS_TOKEN="${GITHUB_TOKEN:-}"

ansible-playbook -i clo_inventory -e @ocp_cluster_logging_vars.yml playbooks/ocp-cluster-logging.yml
