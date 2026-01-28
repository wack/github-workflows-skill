#!/bin/bash
# Build script for GitHub Workflows Claude Code Skill
# Outputs a zip file containing the skill

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="github-workflows-skill"
OUTPUT_DIR="${SCRIPT_DIR}/dist"
OUTPUT_FILE="${OUTPUT_DIR}/${SKILL_NAME}.zip"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Remove existing zip if present
rm -f "$OUTPUT_FILE"

# Create the zip file containing the skill
cd "$SCRIPT_DIR"
zip -r "$OUTPUT_FILE" SKILL.md

echo "Skill package created: $OUTPUT_FILE"
