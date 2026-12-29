# Установка Browser Check — проверка веб-флоу по снапшотам

## Вариант 1. skills-CLI

```bash
npx -y skills@latest add Stason1985/browser-check -g -y
```

## Вариант 2. Вручную

```bash
git clone https://github.com/Stason1985/browser-check.git
cd browser-check
python3 skills/browser-check/scripts/browser_check.py --help
python3 skills/browser-check/scripts/browser_check.py --demo
```

## Вариант 3. Через npm

```bash
npm install -g @szhmi/browser-check-spru
```

## Вариант 4. Копирование в каталог скиллов

```bash
./install.sh ~/.claude/skills/browser-check
```

Скилл работает офлайн: Python 3.12+, только стандартная библиотека.
