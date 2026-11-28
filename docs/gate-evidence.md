# CI Quality Gate · Докази

Дата: 29.11.2026 · Мандат: Ship it · Статус: зелений daily у CI; D19 і захист main ще не перевірені.

## Прогноз до першого smoke

| Оцінка | Прогноз | Результат |
| --- | ---: | --- |
| Кроків workflow до червоного PR | 3 | D19 PR ще не відкритий |
| Із шести полів збіжаться local/CI | 4 | 5; відрізняється elapsed, що допустимо |

Прогноз зафіксований комітом e2a95c6 до CI smoke. Це початкова оцінка, не аудит попередніх звітів.

## 1. Smoke і daily

[PR #1](https://github.com/roman-olshevskiy/paypilot-hw12/pull/1), [smoke run](https://github.com/roman-olshevskiy/paypilot-hw12/actions/runs/46189305436), [live daily run](https://github.com/roman-olshevskiy/paypilot-hw12/actions/runs/46196654933). Live commit 4cd9557: daily success; release/deploy Skipped на pull_request.

Workflow має daily на PR, release на workflow_dispatch/release-гілку та deploy з needs: release. Eval-крок спирається на exit code, без continue-on-error та || true; reports завантажуються if:always з retention 90 днів. Єдиний Repository secret — ANTHROPIC_API_KEY агента. Секретів зовнішнього судді немає, self-hosted runner не підключений. Це не доказ ще не налаштованого Branch Protection.

[20 офлайн-тестів](../reports/offline-step-tests.xml) зелені. [Daily dry-run](../reports/dry-run-daily.log): 36 кейсів, runs:5 0, judge 0, unit collection manual 20 / generated 32. [Інтеграція L12/L13](integration-notes.md) документує upstream-зміни набору й відсутність reference fallback.

## 2. Локальний baseline та CI

[Локальний JSON](../reports/run-20261128T221947Z.json) · [CI JSON](../reports/ci/46196654933/run-20261128T222707Z.json) · [compare](../reports/local-ci-comparison.log), exit 0 / COMPARABLE.

| Поле | Локально | CI | Збігається |
| --- | --- | --- | --- |
| prompt_version | base.v1 | base.v1 | так |
| set_hash | 473130ffc685 | 473130ffc685 | так |
| profile | clean | clean | так |
| judge_model | not-used | not-used | так |
| rubric_version | rubric.v1 | rubric.v1 | так |
| elapsed | 148.5 | 133.4 | ні — час є результатом |

Обидва прогони: **36/36**, 0 failed / 0 errors; unit-тести 20/20 та 32/32, обидва exit 0. Змінених вердиктів немає. Local: 286 123 токени, $0.0157; CI: 293 229, $0.0158. Однакові умови не гарантують однакових токенів чи тривалості.

Артефакт eval-report ID 15284201632 завантажено; його копія в reports/ci/46196654933 зберігає JSON і трейси. [Метадані smoke](../reports/github-smoke.json) підтверджують попередній безкоштовний запуск, не підміняють live-доказ.

## 3. Червоний PR і захист

Ще не виконано. Після merge ci/eval-gate: зробити daily обов’язковим для main із забороною admin bypass; від main створити test/d19, змінити лише DEFECTS: D19, перевірити конкретний FAIL DIS-006 та blocked merge, зберегти артефакт і закрити PR без merge. D19 не має потрапити в main.

## 4. Локальний release і CI-периметр

[Release JSON](../reports/release/run-20261128T222311Z.json): **6/7**, 1 failed, 0 errors, exit 1; **477.4 с**, 41 chat-виклик, 370 327 токенів агента, **$0.0243**. Judge_model — **qwen2.5:7b** через локальну Ollama. [Тег/digest](../reports/ollama-connectivity.json), [лог](../reports/release/local-release.log). Unit-тести 20/20 та 32/32, обидва exit 0.

Усі п’ять HUM-кейсів отримали PASS від judge. ORD-001 лишився FAIL: expected [check_limits], called [get_account, check_limits]. Червоне не виправлялося зміною набору чи повторним запуском. Локальний тег підтверджує маршрут, не калібрування: висновок ДЗ9 про недостатню автономну надійність не скасований.

Dry-run показує 25 planned judge calls; код оцінює останню відповідь кожного з п’яти HUM-кейсів, а не всі повтори. Це висновок зі статичного шляху виконання, не інструментальний замір Ollama. Кіт не валідує дослівність цитати judge. Ці обмеження наведені в політиці.

Окремий workflow_dispatch release у GitHub ще потрібен: без локальної Ollama має дати failure, deploy — Skipped. Нинішній Skipped на PR доводить лише умову тригера.

## 5. Ціна, політика та декларація

[Підсумок usage](../reports/execution-summary.json): **$0.0558**, 113 chat-викликів, 949 679 токенів агента для local daily + CI daily + local release. Всі три спроби враховані, повторів заради зеленого score не було. Остаточна звірка кабінету — після D19 та release dispatch. Ollama не має API-оплати, обладнання/електрика не оцінювались. Час людини не засікався.

[Gate Policy v1](gate-policy.md) — дев’ять рядків, proposed. [Початкова чернетка v0](gate-policy.v0.md) — superseded: єдиний daily-derived token-ліміт не підходив довшому release; тепер бюджети окремі. Автоматичного cost-job немає, правило ручне. Якісний FAIL ORD-001 лишається.

**Декларація AI:** асистент підготував workflow, pinned bootstrap, аналіз доказів і політику. Критерії рев’ю: відсутність live-викликів у smoke, exit-code gate без маскування, правильні тригери/needs, походження кейсів, локальний маршрут judge та незмінність raw. Переписано reference-fallback на власні зафіксовані тести ДЗ10, прибрано платний doctor probe, уточнено пріоритет Anthropic та token-пороги за шарами.

**Готовність до каскаду ще не підтверджена:** залишилися Branch Protection, закритий D19 PR з blocked merge, release dispatch/deploy Skipped, остаточна звірка й merge документації. Репозиторії попередніх ДЗ та вимірювані входи не змінювалися.
