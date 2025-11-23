#!/bin/bash

# Цветовая схема
export GREEN='\033[0;32m'
export YELLOW='\033[1;33m'
export RED='\033[0;31m'
export BLUE='\033[0;34m'
export NC='\033[0m' # No Color

# Логгеры
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Функция вопроса (Да/Нет)
ask_yes_no() {
    local prompt="$1"
    local default="$2" # Y or N
    local choice
    
    if [ "$default" == "Y" ]; then
        echo -e "${YELLOW}[?] $prompt${NC} (Y/n)"
    else
        echo -e "${YELLOW}[?] $prompt${NC} (y/N)"
    fi
    
    read -r choice
    # Если пусто, берем дефолт
    if [ -z "$choice" ]; then
        choice=$default
    fi

    if [[ "$choice" =~ ^[Yy]$ ]]; then
        return 0 # true
    else
        return 1 # false
    fi
}