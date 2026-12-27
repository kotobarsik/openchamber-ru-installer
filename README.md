# Русский язык для OpenChamber Desktop

[![Версия](https://img.shields.io/github/v/release/kotobarsik/openchamber-ru-installer?label=версия)](https://github.com/kotobarsik/openchamber-ru-installer/releases/latest)
[![Скачивания](https://img.shields.io/github/downloads/kotobarsik/openchamber-ru-installer/total?label=скачивания)](https://github.com/kotobarsik/openchamber-ru-installer/releases)
[![Проверка Windows](https://github.com/kotobarsik/openchamber-ru-installer/actions/workflows/desktop.yml/badge.svg)](https://github.com/kotobarsik/openchamber-ru-installer/actions/workflows/desktop.yml)

## Как установить на Windows x64

1. Закройте [OpenChamber Desktop](https://github.com/openchamber/openchamber/releases/latest) через **Quit and stop server** в меню значка рядом с часами.
2. Выполните в PowerShell команду ниже. Она скачает и запустит [установщик](install-desktop-ru.ps1) из этого репозитория.
3. Откройте OpenChamber и выберите **Settings → Appearance → Language → Russian**.

```powershell
irm https://raw.githubusercontent.com/kotobarsik/openchamber-ru-installer/main/install.ps1 | iex
```

**Через ZIP** — скачайте `OpenChamber-RU-v…zip` из [последнего релиза](https://github.com/kotobarsik/openchamber-ru-installer/releases/latest), распакуйте и дважды нажмите `Установить.cmd` вместо шага 2.

## Обновление и удаление

После обновления OpenChamber повторите установку. Для свежего перевода используйте команду выше или заново скачайте ZIP.

Чтобы удалить перевод, закройте приложение и сервер. Запустите `Удалить.cmd` из распакованной папки или выполните в PowerShell

```powershell
irm https://raw.githubusercontent.com/kotobarsik/openchamber-ru-installer/main/uninstall.ps1 | iex
```

**Возникла проблема?** [Сообщить об ошибке](https://github.com/kotobarsik/openchamber-ru-installer/issues/new?template=bug.yml)

[Параметры запуска, резервные копии и проверка совместимости](TECHNICAL.md)

[MIT](LICENSE) распространяется на вклад kotobarsik и материалы OpenChamber. Права на вклад других авторов сохраняются за ними, если они не согласовали иные условия.
