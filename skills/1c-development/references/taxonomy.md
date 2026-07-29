# Каноническая таксономия навыков 1С

Инвентаризация открытых коллекций (~250 `SKILL.md`) сведена к 16 доменам. Операции `info`, `validate`, `compile`, `edit`, `add/remove`, `dump/load` являются режимами доменного навыка, а не отдельными навыками.

Этот пакет сознательно остаётся **консолидированным**: один skill + references по доменам. Микро-навыки CRUD уместны в CLI-ориентированных наборах, но для Cursor Agent дают шум и дубли.

| Домен | Reference | Объединённые темы |
|---|---|---|
| project-context | [project-context.md](project-context.md) | инициализация проекта, версии, архитектура, планирование |
| bsl | [bsl.md](bsl.md) | модули, API, контексты компиляции, ошибки, транзакции |
| queries-skd | [queries-skd.md](queries-skd.md) | запросы, временные таблицы, виртуальные таблицы, СКД |
| configuration | [metadata-extensions.md](metadata-extensions.md) | CF, метаданные, XML, инспекция, валидация |
| extensions | [metadata-extensions.md](metadata-extensions.md) | CFE, заимствование, перехваты, diff, совместимость |
| managed-forms | [managed-forms.md](managed-forms.md) | формы, команды, интерфейс, клиент-сервер |
| bsp | [bsp.md](bsp.md) | БСП, дополнительные отчёты/обработки, печать, команды |
| security | [security.md](security.md) | роли, RLS, привилегии, секреты, внешние ресурсы |
| data-runtime | [data-runtime.md](data-runtime.md) | регистры, проведение, блокировки, фон, обмены, миграции |
| external-artifacts | [external-artifacts.md](external-artifacts.md) | EPF, ERF, MXL, макеты, печатные формы |
| build-db | [build-db.md](build-db.md) | Конфигуратор CLI, базы, XML/CF/DT, сборка и обновление |
| testing | [quality.md](quality.md) | модульные тесты, Vanessa Automation, web/UI, smoke |
| review-debug | [quality.md](quality.md) | ревью, расследование дефектов, журнал, производительность |
| platform-docs | [platform-docs.md](platform-docs.md) | синтаксическая справка, версия платформы, БСП API |
| mcp-live-db | [mcp-live-db.md](mcp-live-db.md) | метаданные и данные живой базы, sandbox и границы записи |
| lifecycle | [lifecycle.md](lifecycle.md) | git, CI, поставка, резервирование, откат и обновление |

## Правило дедупликации

1. Объединять навыки с одинаковым объектом и разными CRUD-глаголами в один домен.
2. Сохранять отдельный workflow только когда порядок действий хрупок и проверяем.
3. Выносить подробные XML-схемы и версии API в references, а не в основной prompt.
4. Не объединять чтение живой базы с правом записи или исполнения кода.
5. Не переносить текст из несовместимо лицензированного источника; независимо формулировать общий вывод.
6. Держать reference прикладным чеклистом: решение → антипаттерны → проверка; избегать копипасты учебников.
