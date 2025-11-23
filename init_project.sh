#!/bin/bash

# Определяем путь к библиотекам относительно скрипта
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/setup_lib"

# Подключаем модули
source "$LIB_DIR/ui.sh"
source "$LIB_DIR/git.sh"
source "$LIB_DIR/github.sh"

# --- MAIN FLOW ---

echo -e "${GREEN}=== MODULAR PROJECT SETUP ===${NC}"

# 1. Сбор данных
CURRENT_DIR=$(basename "$PWD")
echo -e "${YELLOW}[?] Имя репозитория?${NC} (Enter = $CURRENT_DIR)"
read -r INPUT_NAME
REPO_NAME=${INPUT_NAME:-$CURRENT_DIR}

VISIBILITY="private"
if ask_yes_no "Сделать репозиторий ПУБЛИЧНЫМ (Public)?" "N"; then
    VISIBILITY="public"
fi

echo -e "${YELLOW}[?] Описание проекта?${NC} (Enter = пусто)"
read -r DESCRIPTION

# 2. Локальные Git операции
ensure_gitignore
git_init_and_commit

# 3. Удаленные операции (GitHub)
github_create_repo "$REPO_NAME" "$VISIBILITY" "$DESCRIPTION"