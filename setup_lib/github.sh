#!/bin/bash

github_create_repo() {
    local name=$1
    local visibility=$2
    local desc=$3

    log_info "Подготовка к созданию репо: $name ($visibility)..."

    # Формируем массив аргументов для безопасности
    CMD_ARGS=("repo" "create" "$name" "--$visibility" "--source=." "--remote=origin" "--push")
    
    if [ -n "$desc" ]; then
        CMD_ARGS+=("--description" "$desc")
    fi

    if ask_yes_no "Создать удаленный репо и запушить?" "Y"; then
        gh "${CMD_ARGS[@]}"
        
        if [ $? -eq 0 ]; then
            log_success "Репозиторий создан и код залит! 🚀"
        else
            log_error "Ошибка при создании репозитория."
            exit 1
        fi
    else
        log_warn "Операция отменена пользователем."
    fi
}