#!/bin/bash
set -e

# This script is meant to be used to copy the schema and configurations
# in this repository and put them into `discovery-solr-core-confs`
# for local review and later contribution back to the cores

# Define paths (assuming peer directories)
DEVOPS_REPO_PATH="../../discovery-solr-core-confs"
TARGET_CORE_DIR="$DEVOPS_REPO_PATH/jisu"

echo "🔄 Syncing Solr configuration to DevOps repository discovery-solr-core-confs..."

# 1. Validation check
if [ ! -d "$DEVOPS_REPO_PATH" ]; then
    echo "❌ Error: Could not find discovery-solr-core-confs repo at $DEVOPS_REPO_PATH"
    echo "Please ensure it is cloned in the same parent directory."
    exit 1
fi

# 2. Sync the configuration files (Using rsync to safely overwrite/update)
# This copies contents of your local config folder to the specific devops core folder
rsync -av --delete ./solr-config/ "$TARGET_CORE_DIR/"

echo "✅ Sync complete!"
echo "🚀 Navigating to DevOps repo to review changes..."

# 3. Helpful Git shortcut
cd "$DEVOPS_REPO_PATH"
git status
