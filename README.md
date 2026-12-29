# Browser Check — проверка веб-флоу по снапшотам

Проверяет пользовательский сценарий по локальным HTML-снапшотам: текст, селектор, отсутствие элемента, поля формы.

## Что делает

Описывает сценарий в JSON-файле и проверяет его по локальным HTML-снапшотам — без сети
и без браузера. Каждый шаг: страница, ожидаемый текст, селектор элемента, отсутствие
элемента, значения полей формы, заголовок страницы.

```json
{"steps": [
  {"name": "лендинг", "page": "landing.html", "expect_text": "Квартиры"},
  {"name": "форма", "page": "form.html", "expect_field": {"name": "phone", "value": "999"}},
  {"name": "спасибо", "page": "thanks.html", "expect_absent": ".error"}
]}
```

Коды возврата: `0` — все шаги прошли, `1` — шаг упал, `2` — ошибка входных данных.

## Установка

```bash
npm install -g browser-check-spru
```

Или через skills-CLI:

```bash
npx -y skills@latest add Stason1985/browser-check -g -y
```

## Использование

```bash
python3 skills/browser-check/scripts/browser_check.py flow.json
python3 skills/browser-check/scripts/browser_check.py flow.json --json
python3 skills/browser-check/scripts/browser_check.py --demo
```

## Офлайн по умолчанию

Только стандартная библиотека Python 3.12+, без ключей, без сетевых вызовов и телеметрии.

## MCP

В пакете есть манифест MCP для `io.github.Stason1985/browser-check`. Монтирование в реестр агентов — отдельный согласуемый шаг.

## Лицензия

MIT. Оригинальная работа, написана с нуля.
