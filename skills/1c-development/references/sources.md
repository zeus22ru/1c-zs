# Реестр источников и лицензий

Дата инвентаризации: 2026-07-11.  
Дата углубления матчасти: 2026-07-29.

## Основные коллекции (покрытие и таксономия)

- `Nikolay-Shirokov/cc-1c-skills` — MIT; XML/CLI/формы/СКД/EPF/ERF/CFE/web; использован для карты доменов и пробелов покрытия.
- `Desko77/claude-code-skills-1c` / `Desko77/cursor-1c-skills` — MIT; разработка, справка, MCP, оптимизация запросов; использован для сравнения тем.
- `Arman-Kudaibergenov/1c-ai-development-kit` — AGPL-3.0; только сравнение покрытия и идей укрупнения expert-навыков, текст не переносился.
- `comol/ai_rules_1c` — корневая лицензия не обнаружена на момент инвентаризации; только обнаружение тем и независимый синтез.

## Первичные стандарты и инструменты

- Система стандартов разработки 1С (ИТС; публичные зеркала вроде `v8std.ru`): #std469 общие модули, #std661 блокирующее чтение остатков, связанные нормы транзакций и оформления.
- Платформенные материалы 1С по управляемым блокировкам и расширениям конфигурации.
- `1c-syntax/bsl-language-server` — диагностики как машиночитаемые стандарты BSL.
- `vanessa-opensource/vanessa-automation` и `vanessa-opensource/add` — сценарное тестирование и quality tooling.
- `oscript-library/gitsync` — синхронизация хранилища 1С и Git.
- `ROCTUP/1c-mcp-toolkit`, `feenlace/mcp-1c` — паттерны доступа к метаданным и данным живой базы.
- Требования 1cFresh к дополнительным отчётам/обработкам и длительным операциям БСП — для ограничений безопасного режима и фона.

## Метод

1. Инвентаризация открытых skill-коллекций → дедуп в 16 доменов.
2. Сверка пробелов с платформенными стандартами (модули, блокировки, расширения, СКД, БСП).
3. Независимое переформулирование в references этого пакета: чеклисты, антипаттерны, проверки.
4. Дословный перенос чужого `SKILL.md` не выполнялся; для AGPL и неясных лицензий — только идеи покрытия.

## Ссылки

- https://github.com/Nikolay-Shirokov/cc-1c-skills
- https://github.com/Desko77/claude-code-skills-1c
- https://github.com/Desko77/cursor-1c-skills
- https://github.com/Arman-Kudaibergenov/1c-ai-development-kit
- https://github.com/comol/ai_rules_1c
- https://github.com/1c-syntax/bsl-language-server
- https://github.com/vanessa-opensource/vanessa-automation
- https://github.com/oscript-library/gitsync
- https://v8std.ru/std/469/
- https://v8std.ru/std/661/
- https://v8.1c.ru/platforma/upravlenie-blokirovkami-v-tranzakcii/
- https://1cfresh.com/articles/so_addprocess_req
