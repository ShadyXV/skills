#!/usr/bin/env bash
# ==============================================================================
# Agent Skills Installer
# Standardized Open Agent Skill Installer for Multi-Agent Coding Assistants
# ==============================================================================

set -e

# Default directories for popular AI Agent platforms
GEMINI_SKILLS_DIR="$HOME/.gemini/config/skills"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
CUSTOM_SKILLS_DIR=""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SOURCE_DIR="$SCRIPT_DIR/skills"

MODE="symlink" # Default: symlink. Options: symlink, copy
SKILL_TARGET="all"
TARGET_AGENT="gemini" # Options: gemini, claude, all, custom

usage() {
    echo "Usage: ./install.sh [options]"
    echo ""
    echo "Options:"
    echo "  -s, --skill <name|all>  Specify skill name to install (default: all)"
    echo "  -a, --agent <target>    Target agent: gemini, claude, all, custom (default: gemini)"
    echo "  -m, --mode <symlink|copy> Installation mode: symlink or copy (default: symlink)"
    echo "  -d, --dir <path>        Custom target directory (used when agent is 'custom')"
    echo "  -h, --help              Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./install.sh                                 # Symlinks all skills to ~/.gemini/config/skills"
    echo "  ./install.sh -a claude                       # Symlinks all skills to ~/.claude/skills"
    echo "  ./install.sh -s git-commit -m copy           # Copies 'git-commit' skill to ~/.gemini/config/skills"
    echo "  ./install.sh -a custom -d ~/.myagent/skills  # Symlinks all skills to custom path"
    exit 0
}

# Parse command line options
while [[ $# -gt 0 ]]; do
    case "$1" in
        -s|--skill)
            SKILL_TARGET="$2"
            shift 2
            ;;
        -a|--agent)
            TARGET_AGENT="$2"
            shift 2
            ;;
        -m|--mode)
            MODE="$2"
            shift 2
            ;;
        -d|--dir)
            CUSTOM_SKILLS_DIR="$2"
            TARGET_AGENT="custom"
            shift 2
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo "Unknown option: $1"
            usage
            ;;
    esac
done

if [ ! -d "$SKILLS_SOURCE_DIR" ]; then
    echo "Error: Source skills directory '$SKILLS_SOURCE_DIR' not found."
    exit 1
fi

get_target_dirs() {
    case "$TARGET_AGENT" in
        gemini)
            echo "$GEMINI_SKILLS_DIR"
            ;;
        claude)
            echo "$CLAUDE_SKILLS_DIR"
            ;;
        all)
            echo "$GEMINI_SKILLS_DIR $CLAUDE_SKILLS_DIR"
            ;;
        custom)
            if [ -z "$CUSTOM_SKILLS_DIR" ]; then
                echo "Error: Custom target directory required (-d / --dir)." >&2
                exit 1
            fi
            echo "$CUSTOM_SKILLS_DIR"
            ;;
        *)
            echo "Error: Unknown agent target '$TARGET_AGENT'" >&2
            exit 1
            ;;
    esac
}

install_skill() {
    local skill_name="$1"
    local dest_base_dir="$2"

    local src_skill_path="$SKILLS_SOURCE_DIR/$skill_name"
    local dest_skill_path="$dest_base_dir/$skill_name"

    if [ ! -d "$src_skill_path" ]; then
        echo "Warning: Skill '$skill_name' does not exist in $SKILLS_SOURCE_DIR. Skipping."
        return
    fi

    mkdir -p "$dest_base_dir"

    # Remove existing link/directory if present
    if [ -L "$dest_skill_path" ] || [ -d "$dest_skill_path" ]; then
        rm -rf "$dest_skill_path"
    fi

    if [ "$MODE" = "symlink" ]; then
        ln -s "$src_skill_path" "$dest_skill_path"
        echo "  [SYMLINKED] $skill_name -> $dest_skill_path"
    else
        cp -R "$src_skill_path" "$dest_skill_path"
        echo "  [COPIED]    $skill_name -> $dest_skill_path"
    fi
}

TARGET_DIRS=$(get_target_dirs)

echo "=========================================================================="
echo " Installing Agent Skills ($MODE mode)"
echo "=========================================================================="

for dest_dir in $TARGET_DIRS; do
    echo "Target Directory: $dest_dir"

    if [ "$SKILL_TARGET" = "all" ]; then
        for skill_dir in "$SKILLS_SOURCE_DIR"/*; do
            if [ -d "$skill_dir" ]; then
                skill_name=$(basename "$skill_dir")
                install_skill "$skill_name" "$dest_dir"
            fi
        done
    else
        install_skill "$SKILL_TARGET" "$dest_dir"
    fi
done

echo ""
echo "Installation completed successfully!"
