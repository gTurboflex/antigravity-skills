# Antigravity Skills

Приватный репозиторий для быстрого переноса установленных скиллов **Antigravity** между Windows и MacBook.

## Быстрая установка на MacBook

Выполните в Терминале:

```bash
git clone https://github.com/gTurboflex/antigravity-skills.git ~/antigravity-skills
bash ~/antigravity-skills/install-mac.sh
```

Если на MacBook уже подключён GitHub CLI (`gh`), можно ещё проще:

```bash
gh repo clone gTurboflex/antigravity-skills ~/antigravity-skills && bash ~/antigravity-skills/install-mac.sh
```

*(Репозиторий приватный — убедитесь, что вы вошли в аккаунт `gTurboflex` в `git` или `gh`.)*

## Быстрая установка на Windows

Откройте PowerShell в папке клонированного репозитория и выполните:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1
```

## Что установится

* **Office Documents (Anthropic Skills)** → `~/.gemini/config/plugins/office-documents/`
  * `docx` — создание и редактирование Word-документов (`.docx`)
  * `pdf` — чтение, разбор, объединение и создание PDF (`.pdf`)
  * `pptx` — создание и редактирование презентаций PowerPoint (`.pptx`)
  * `xlsx` — работа с таблицами Excel и CSV (`.xlsx`, `.csv`)

Источник скиллов: [anthropics/skills](https://github.com/anthropics/skills).

## Что добавить в 1 клик в самом Antigravity (Маркетплейс)

Эти плагины ставятся напрямую из встроенного каталога **Antigravity → Plugins / Marketplace**:

* **Superpowers** — методология планирования, TDD, отладки и проверки задач.
* **GitHub** — подключение аккаунта `gh` (если нужно работать с репозиториями прямо на MacBook: `Plugins → GitHub → Accounts`).

## Обновление скиллов на MacBook

Если позже в репозиторий добавятся новые скиллы:

```bash
cd ~/antigravity-skills && git pull && bash ./install-mac.sh
```
