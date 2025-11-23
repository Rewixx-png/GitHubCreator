#!/bin/bash

ensure_gitignore() {
    if [ -f ".gitignore" ]; then
        log_info ".gitignore уже существует. Пропускаем создание."
        return
    fi

    log_warn ".gitignore не найден. Генерирую безопасный дефолт (Node + Python)..."
    
    cat <<EOT >> .gitignore
# --- System ---
.DS_Store
Thumbs.db
*.log

# --- IDE ---
.idea/
.vscode/
*.swp

# --- Node.js ---
node_modules/
dist/
build/
coverage/
.env
.env.local
.npm/

# --- Python ---
__pycache__/
*.py[cod]
*$py.class
venv/
.venv/
env/
*.egg-info/
EOT
    log_success ".gitignore создан (включая блок __pycache__)."
}

git_init_and_commit() {
    if [ ! -d ".git" ]; then
        git init -b main
        log_success "Git инициализирован (ветка main)."
    fi

    # Проверка статуса
    if [ -n "$(git status --porcelain)" ]; then
        if ask_yes_no "Есть незакоммиченные файлы. Сделать 'git add .' и коммит?" "Y"; then
            git add .
            git commit -m "feat: initial commit"
            log_success "Файлы зафиксированы."
        fi
    else
        log_info "Нет изменений для коммита."
    fi
}