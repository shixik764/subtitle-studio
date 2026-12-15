<img src="docs/banner.svg" width="100%" alt="Subtitle Studio">

# 🎙 Subtitle Studio

![Node](https://img.shields.io/badge/Node.js-%E2%89%A518-339933?logo=node.js&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue)
![Platform](https://img.shields.io/badge/Platform-Windows-0078D6?logo=windows&logoColor=white)
![OBS](https://img.shields.io/badge/OBS-Browser%20Source-302E31?logo=obsstudio&logoColor=white)

**Бесплатные живые субтитры RU→EN и перевод чата Twitch прямо в OBS.**
Без подписок, без аккаунтов, без пробных периодов. Зрители видят перевод сразу в картинке стрима — им не нужно ничего настраивать.

---

## ✨ Возможности

**Субтитры голоса**
- Распознавание русской речи в реальном времени (Web Speech API, Edge/Chrome)
- Автоперевод RU→EN с фолбэком: Google → MyMemory → оригинал
- Автоперезапуск распознавания при обрыве (до 100 попыток)
- Разбивка длинных фраз на читаемые куски, настройка времени показа
- Живая история RU/EN прямо в панели

**Чат Twitch**
- Прямое анонимное подключение к IRC канала — без ботов и токенов
- Перевод каждого сообщения, оригинал + перевод в две строки
- Эмодзи: нативные Twitch + **7TV / BTTV / FFZ** канала
- Цвет ников как в Twitch (или свой), фильтры ботов и ссылок
- Автопереподключение при обрыве

**Оформление и удобство**
- Редактор стиля: шрифты (20+), размер, цвет, обводка, фон строк, выравнивание
- Ползунки **с числовым вводом** и единицами измерения
- Пресеты отдельно для субтитров и для чата (файлы в `presets/`)
- Живой предпросмотр с демо-сообщениями, даже когда чат молчит
- Два OBS-оверлея: `?obs=1` (субтитры) и `?chat=1` (чат), стабильный рендер без «тряски»
- Тёмный интерфейс, кастомные скроллбары, кнопки копирования URL

---

## 📸 Скриншоты

| Панель субтитров | Панель чата |
|---|---|
| ![panel](docs/screenshots/panel-subtitles.png) | ![chat](docs/screenshots/panel-chat.png) |

| Субтитры в OBS | Чат в OBS |
|---|---|
| ![obs-sub](docs/screenshots/obs-subtitles.png) | ![obs-chat](docs/screenshots/obs-chat.png) |

![hero](docs/screenshots/hero.png)

---

## 📦 Требования

- Windows 10/11
- [Node.js](https://nodejs.org/) **18+** (LTS)
- Microsoft Edge или Google Chrome (нужен Web Speech API)
- OBS Studio (источник «Браузер»)
- Интернет (распознавание речи и перевод работают через внешние сервисы)

## 🚀 Быстрый старт

1. Скачай репозиторий (Code → Download ZIP) и распакуй, либо `git clone`.
2. Запусти **`start.bat`** — откроется Edge и поднимется локальный сервер.
3. В панели нажми **🎤 СТАРТ** и разреши микрофон. Говори по-русски — в истории появится EN.
4. Вкладка **Чат Twitch**: введи канал → **Подключить чат**.
5. В OBS добавь два источника **Браузер**:

| Источник | URL | Размер (рекоменд.) |
|---|---|---|
| Субтитры | `http://localhost:8080/?obs=1` | 1920 × 300 |
| Чат | `http://localhost:8080/?chat=1` | 1920 × 400 (или 600 × 400 сбоку) |

6. Настрой стиль под сцену, сохрани пресет — готово. Зрители видят перевод без каких-либо действий.

> Окно консоли не закрывай — это и есть сервер. Сверни его в трей/панель задач.

---

## 🧠 Как это работает

```mermaid
flowchart LR
  MIC[🎤 Микрофон] --> SR[Edge / Chrome<br>Web Speech API ru-RU]
  SR -->|POST /api/push| SV[Node-сервер<br>localhost:8080]
  IRC[Twitch IRC<br>анонимно, wss] -->|POST /api/chat/push| SV
  SV --> TR[Перевод:<br>Google gtx → MyMemory]
  SV --> EM[Эмодзи:<br>Twitch / 7TV / BTTV / FFZ]
  O1[OBS Browser ?obs=1] -->|poll /api/get| SV
  O2[OBS Browser ?chat=1] -->|poll /api/chat/get| SV
```

Браузер слушает микрофон и чат, сервер переводит и собирает эмодзи, OBS просто забирает готовую картинку. Поэтому OBS не нужны ни микрофон, ни плагины, ни разрешения.

---

## ⚙️ Настройки

**Субтитры:** шрифт, размер (px), цвет текста, цвет и толщина обводки (px), время показа (с), макс. длина строки, режим «без разбивки», фон предпросмотра.

**Чат:** шрифт, размер текста (px), размер эмодзи (px), цвет ника (Twitch/свой), цвет текста, обводка, размер и прозрачность перевода (%), фон строки и его прозрачность, время жизни (с), число строк, выравнивание, показ перевода, фильтры ботов/ссылок.

Все значения хранятся в `settings.json`, пресеты — в `presets/sub/` и `presets/chat/`.

---

## 🛠 Решение проблем

| Симптом | Решение |
|---|---|
| Микрофон молчит | Разреши микрофон в адресной строке; нужен Edge/Chrome и интернет |
| Баннер Edge про «неподдерживаемый флаг» | Убери флаг `--unsafely-treat-insecure-origin-as-secure` из ярлыка — он больше не нужен |
| Чат не подключается | Подожди автопереподключение (3 с); проверь имя канала и интернет |
| Не видны эмодзи 7TV/BTTV/FFZ | Сторонние API иногда лежат; нативные эмодзи Twitch работают всегда |
| В OBS пусто | Нажми «Обновить» у источника; если не помогло — удали и добавь заново (кэш CEF) |
| Порт 8080 занят | Закрой другое приложение или поменяй порт в `server.js` и в URL источников |
| Перевод «кривой» | Это машинный перевод; короткие фразы переводятся заметно лучше |
| Текст дёргается в OBS | Очисти поле «Пользовательский CSS» у источника — стили приходят с сервера |

---

## 🔒 Приватность и ограничения

- Аудио распознаётся движком браузера (серверы Google/Microsoft), текст перевода уходит в Google/MyMemory.
- Чат читается **анонимно** (justinfan), писать в чат инструмент не умеет и не будет.
- Локально хранятся только `settings.json` и пресеты. Телеметрии нет.
- Это локальный инструмент, а не сайт: GitHub Pages его не запустит (нужен Node-сервер).

---

## 🗂 Структура

```text
server.js          — сервер: перевод, эмодзи, пресеты, API
index.html         — панель стримера + два OBS-оверлея в одном файле
start.bat          — запуск в один клик (Edge + сервер)
presets/           — твои пресеты (не в репозитории)
settings.json      — твои настройки (не в репозитории)
```

Запуск без bat: `node server.js` (или `npm start`).

---

## 🇬🇧 English summary

Free, local, no-account tool for Russian streamers: live **RU→EN speech subtitles** and **Twitch chat translation** (with Twitch/7TV/BTTV/FFZ emotes) rendered as OBS browser-source overlays. Viewers need zero setup. Requires Windows, Node 18+, Edge/Chrome, OBS. Run `start.bat`, press START, add `http://localhost:8080/?obs=1` and `?chat=1` as Browser Sources. MIT licensed.

---

## 📄 Лицензия

[MIT](LICENSE) — делай что хочешь, указывай авторство.
Автор: [shixxxyy](https://twitch.tv/shixxxyy)

Поддержать автора:  

[![ДОНАТ]([https://shields.io](https://png.klev.club/uploads/posts/2024-05/png-klev-club-2sf2-p-tvich-donat-png-5.png))]([https://example.com](https://www.donationalerts.com/r/shixxxy))
