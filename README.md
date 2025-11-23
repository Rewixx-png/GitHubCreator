# 🚀 Project Init Scripts

Скрипт для **моментальной** инициализации Git-репозитория и его публикации на GitHub.
Автоматизирует рутину: создание `.gitignore`, первый коммит и привязку remote.

## ✨ Особенности
- **Модульная архитектура**: Логика разбита на UI, Git и GitHub операции.
- **Security First**: Генерирует жесткий `.gitignore` (блокирует `.env`, `__pycache__`, `node_modules`).
- **Интерактивность**: Визард спрашивает имя репо, приватность и описание.
- **Idempotency**: Проверяет наличие `.git` и `.gitignore`, чтобы не переписывать существующее.

## 🛠 Требования
Перед запуском убедись, что у тебя стоят инструменты:
1. **Git**: `git --version`
2. **GitHub CLI**: `gh --version`
3. **Авторизация**: Ты должен быть залогинен (`gh auth login`).

## 🚀 Использование

### 1. Быстрый старт
Находясь в папке скрипта:
```bash
chmod +x init_project.sh
./init_project.sh
```

### 2. Установка в систему (Рекомендовано)
Чтобы вызывать команду `init-repo` из **любой** папки на компьютере, создай симлинк:

```bash
# Замени /path/to/scripts на реальный путь, где лежат файлы
ln -s /path/to/scripts/init_project.sh /usr/local/bin/init-repo

# Теперь просто пиши в терминале:
init-repo
```

## 📂 Структура проекта
```text
.
├── init_project.sh       # 🟢 Точка входа (Main script)
├── setup_lib/            # 📚 Библиотеки функций
│   ├── git.sh            # Логика локального git + .gitignore
│   ├── github.sh         # Взаимодействие с GitHub API
│   └── ui.sh             # Цвета, логирование и промпты
└── README.md             # Ты здесь
```

## 🛡️ Default .gitignore
Скрипт автоматически добавляет:
- **Node.js**: `node_modules`, `dist`, `.env`
- **Python**: `__pycache__`, `venv`, `*.pyc`
- **System**: `.DS_Store`, `.idea`, `.vscode`

---
*DevOps Best Practices enforced.*