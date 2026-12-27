# Русский язык для OpenChamber Desktop

Для Windows x64 · [Скачать перевод в ZIP](https://github.com/kotobarsik/openchamber-ru-installer/releases/latest) · [Результаты проверок](https://github.com/kotobarsik/openchamber-ru-installer/actions/workflows/desktop.yml)

## Как установить

1. Закройте [OpenChamber Desktop](https://github.com/openchamber/openchamber/releases/latest) через **Quit and stop server** в меню значка рядом с часами.
2. Выполните в PowerShell команду ниже. Она скачает и запустит [установщик](install-desktop-ru.ps1) из этого репозитория.
3. Откройте OpenChamber и выберите **Settings → Appearance → Language → Russian**.

```powershell
irm https://raw.githubusercontent.com/kotobarsik/openchamber-ru-installer/main/install.ps1 | iex
```

**Через ZIP** — скачайте `openchamber-ru-desktop-…zip` из раздела **Assets**, распакуйте и запустите `install-desktop-ru.cmd` вместо команды из шага 2.

## Обновление и удаление

После обновления OpenChamber повторите установку. Для свежего перевода используйте команду выше или заново скачайте ZIP.

Чтобы удалить перевод, закройте приложение и сервер. Запустите `uninstall-desktop-ru.cmd` из распакованной папки или выполните в PowerShell

```powershell
irm https://raw.githubusercontent.com/kotobarsik/openchamber-ru-installer/main/uninstall.ps1 | iex
```

**Если установка не удалась**, [сообщите об ошибке](https://github.com/kotobarsik/openchamber-ru-installer/issues/new). Укажите версию OpenChamber, способ установки и текст ошибки без личных данных.

[Параметры запуска, резервные копии и проверка совместимости](TECHNICAL.md)
