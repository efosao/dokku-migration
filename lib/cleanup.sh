#!/bin/bash

# Set error handling
set -e
set -o pipefail

# Default config file
CONFIG_FILE=""

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -c|--config)
            CONFIG_FILE="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Check if config file is provided
if [ -z "$CONFIG_FILE" ]; then
    echo "Error: Config file is required"
    echo "Usage: $0 -c CONFIG_FILE"
    exit 1
fi

# Source the config file
source "$CONFIG_FILE"

# Source utility functions
source "$(dirname "$0")/utils.sh"

if [ -z "${TEMP_DIR:-}" ] || [ ! -d "$TEMP_DIR" ]; then
  echo -e "${RED}Temporary directory not found: ${TEMP_DIR:-unset}${NC}"
  exit 1
fi

# Confirm before proceeding
echo -e "${YELLOW}This script will delete the temporary migration files in:${NC}"
echo -e "${YELLOW}$TEMP_DIR${NC}"
read -p "Do you want to continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
  echo -e "${RED}Cleanup aborted. Temporary files kept in $TEMP_DIR${NC}"
  exit 1
fi

# Remove the temporary directory
rm -rf "$TEMP_DIR"
log "Deleted temporary directory $TEMP_DIR"

log "${GREEN}Cleanup completed successfully!${NC}"
log "Migration process is now fully complete."
log "Please verify that all apps are working correctly on the destination server."
log "If everything is working, you can safely delete the original apps and databases from the source server."
