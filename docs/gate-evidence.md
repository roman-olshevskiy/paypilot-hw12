# CI Quality Gate · Докази

Дата: 28.11.2026. Статус: безкоштовна підготовка; live-прогони не запускалися.

## Прогноз до першого smoke

| Оцінка | До реалізації | Фактичний результат |
| --- | ---: | --- |
| Кроків workflow до червоного PR | 3 | ще не виміряно |
| Із шести полів збіжаться між локальним і CI | 4 | ще не перевірено |

Прогноз 3 / 4 отримано до першого smoke-прогону. Це початкова оцінка, не кількість виконаних кроків чи підтверджених полів.

## 1. Smoke й підготовка

Використовується L13 1ac75e9; [інтеграція з попереднім L12](integration-notes.md). Workflow на цьому етапі лише офлайн: clone залежностей, build, pytest та dry-run. Live daily, secrets та захист main ще не ввімкнені. Після smoke відновлюються daily/release/deploy за вимогами ДЗ; поточний smoke-only YAML не є фінальним гейтом.

Локальні [20/20 тестів](../reports/offline-step-tests.xml) зелені. [Daily dry-run](../reports/dry-run-daily.log): 36 кейсів, 36 запланованих викликів агента, 0 судді, set_hash 473130ffc685. [Release dry-run](../reports/dry-run-release.log): 7 кейсів, 41 запланований виклик агента, 25 судді, set_hash 98ca5238d7c8. Обидва знайшли 20 manual та 32 generated unit-кейси ДЗ10. Фактичних модельних викликів не було.

[Ollama з контейнера](../reports/ollama-connectivity.json): qwen2.5:7b знайдена через GET /api/tags; генерація не запускалася. [Читабельний офлайн-звіт](../reports/preparation.html).

GitHub smoke виконаний: [run 46189305436](https://github.com/roman-olshevskiy/paypilot-hw12/actions/runs/46189305436), job daily — success. [Draft PR #1](https://github.com/roman-olshevskiy/paypilot-hw12/pull/1), перевірений commit 84d28ed. [Доказ із логів та метадані артефакту](../reports/github-smoke.json): 20 passed, daily 36 кейсів, set_hash 473130ffc685, unit collection 20/32, «нічого не викликано». Артефакт eval-smoke збережений на 90 днів. Захист main, секрет, daily live та release не налаштовані.

## 2. Локальний daily baseline

29.11.2026 Europe/Kyiv (raw timestamp — UTC). [Запис](../reports/run-20261128T221947Z.json): **36/36 passed**, 0 failed / 0 errors, exit 0; 148.5 с, 36 chat-викликів, 286 123 токени, **$0.0157** за usage. Профіль clean, base.v1, суддя not-used, rubric.v1, set_hash 473130ffc685. Unit-тести manual 20/20 та generated 32/32, exit 0 в обох каталогах. [Лог](../reports/local-daily-baseline.log), [підсумок](../reports/local-baseline-summary.json).

CI-порівняння ще не виконано; live workflow підготовлений локально та очікує налаштування repository secret ANTHROPIC_API_KEY. Результат локального baseline не є доказом зеленого live CI.
