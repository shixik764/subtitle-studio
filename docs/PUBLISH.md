# Выкладка на GitHub (без знания git)

## 0. Подготовка
1. Сними скриншоты по `docs/SCREENSHOTS.md` и положи в `docs/screenshots/`.
2. Убедись, что в папке НЕТ `settings.json` и `presets/` (или просто не загружай их).

## 1. Создание репозитория
1. github.com → **New repository**.
2. Имя: `subtitle-studio`. Description:
   `Бесплатные живые субтитры RU→EN + перевод чата Twitch (эмодзи 7TV/BTTV/FFZ) как OBS-оверлеи. Локально, без подписок.`
3. Public. Галочки «Add README» НЕ ставь (свой уже есть). **Create repository**.

## 2. Загрузка файлов
1. На странице пустого репо нажми **uploading an existing file**.
2. Перетащи ВСЁ содержимое папки проекта (включая папку `docs` и файл `.gitignore`).
3. Commit message: `v1.0.0 — first public release`. **Commit changes**.

## 3. Оформление
1. **Settings → General → Social preview**: загрузи PNG 1280×640.
   Как получить: открой `docs/banner.svg` в Edge → Win+Shift+S → сохрани как
   `docs/banner.png` (или конвертируй любым онлайн-конвертером svg→png).
2. **About (шестерёнка справа)**: вставь description и topics:
   `obs, twitch, subtitles, translation, streamer, russian, english, live-captions, overlay, nodejs, 7tv, bttv, ffz`

## 4. Релиз (чтобы люди качали ZIP одной кнопкой)
1. **Releases → Draft a new release**.
2. Tag: `v1.0.0`, Title: `Subtitle Studio 1.0.0`.
3. Описание: список фич из README (можно скопировать блок «Возможности»).
4. Прикрепи ZIP: сожми папку проекта БЕЗ `settings.json` и `presets/`.
5. **Publish release**.

## 5. Альтернатива через git (если захочешь)
```bash
git init
git add .
git commit -m "v1.0.0"
git branch -M main
git remote add origin https://github.com/<твой_логин>/subtitle-studio.git
git push -u origin main
```

## Важно
- GitHub Pages НЕ запустит проект (нужен Node-сервер). Репозиторий — для скачивания.
- После правок кода не забывай обновлять скриншоты, если менялся интерфейс.