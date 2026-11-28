# CI Quality Gate · Докази

29.11.2026 · Ship it. **Daily зелений; ДЗ ще не готове до здачі:** захист main, D19 та release dispatch не перевірені.

## Прогноз

Зафіксований до smoke комітом e2a95c6: **3 кроки** до червоного PR і **4 збіги** полів local/CI. Фактично збіглися **5 із 6**, відрізняється elapsed; кількість кроків до D19 ще не виміряна.

## 1. Smoke і daily

[PR #1](https://github.com/roman-olshevskiy/paypilot-hw12/pull/1) · [smoke success](https://github.com/roman-olshevskiy/paypilot-hw12/actions/runs/46189305436) · [live daily success](https://github.com/roman-olshevskiy/paypilot-hw12/actions/runs/46196654933), commit 4cd9557.

Daily запускається на PR; release — вручну/з release-гілки, deploy має needs:release. Eval повертає власний exit code без continue-on-error чи маскування. Upload працює if:always, retention 90 днів. Є лише ключ агента Anthropic; зовнішнього judge-сервісу та self-hosted runner немає. На PR release/deploy отримали Skipped.

[Офлайн-тести](../reports/offline-step-tests.xml): 20/20. [Daily dry-run](../reports/dry-run-daily.log): 36 кейсів, judge 0, runs:5 0. [Походження коду й набору](integration-notes.md); reference fallback прибрано.

## 2. Local проти CI

[Local JSON](../reports/run-20261128T221947Z.json) · [CI JSON](../reports/ci/46196654933/run-20261128T222707Z.json) · [compare](../reports/local-ci-comparison.log): COMPARABLE, exit 0, змінених вердиктів немає.

| Поле | Local | CI |
| --- | --- | --- |
| prompt_version | base.v1 | base.v1 |
| set_hash | 473130ffc685 | 473130ffc685 |
| profile | clean | clean |
| judge_model | not-used | not-used |
| rubric_version | rubric.v1 | rubric.v1 |
| elapsed, с | 148.5 | 133.4 |

Обидва: **36/36**, 0 failed/errors; unit-тести manual **20/20**, generated **32/32**, exit 0. Збіглися всі п’ять умов; elapsed — результат, не умова. CI артефакт eval-report ID 15284201632 скопійовано в reports/ci/46196654933 разом із трейсами.

## 3. D19 і захист main

**Очікується:** merge PR #1 → required daily + no admin bypass → test/d19 від main → FAIL конкретного кейса й blocked merge → закриття PR без злиття. Артефакт треба зберегти; D19 не має потрапити в main. Наявний зелений CI цього ще не доводить.

## 4. Release у периметрі

[Release JSON](../reports/release/run-20261128T222311Z.json) · [лог](../reports/release/local-release.log) · [тег/digest Ollama](../reports/ollama-connectivity.json).

Результат **6/7**, 1 failed, 0 errors, exit 1; **477.4 с**, 41 chat-виклик. Judge_model **qwen2.5:7b**, п’ять HUM отримали PASS. **ORD-001 FAIL:** expected [check_limits], called [get_account, check_limits]. Unit-тести 20/20 та 32/32, exit 0. Набір не правили, прогін не повторювали.

[Обмеження judge](gate-policy.md#межі-довіри): dry-run planned 25 не є виміряною кількістю оцінювань; код оцінює останню відповідь кожного HUM-кейса. Локальний тег не доводить точність. Окремий GitHub release dispatch із failure та deploy Skipped ще потрібний; Skipped на PR перевіряє тільки тригер.

## 5. Ціна, політика й декларація

| Прогін | Токени агента | Usage, USD |
| --- | ---: | ---: |
| Local daily | 286 123 | 0.0157 |
| CI daily | 293 229 | 0.0158 |
| Local release | 370 327 | 0.0243 |
| **Разом** | **949 679** | **0.0558** |

[Облік](../reports/execution-summary.json): 113 chat-викликів. Фінальна звірка кабінету — після решти прогонів. Ollama без API-оплати; обладнання, електрика й час людини не оцінені.

[Policy v1](gate-policy.md) — proposed; [v0](gate-policy.v0.md) — superseded через спільний token-ліміт для різних шарів. Автоматичного cost-job немає.

**Декларація AI:** асистент підготував workflow, bootstrap, аналіз і політику. Критерії рев’ю: exit-code gate, тригери/needs, периметр, походження входів і незмінність raw. Переписано reference fallback на pinned ДЗ10, прибрано платний doctor probe, задано Anthropic і розділено token-бюджети.

**До готовності L14:** required check, D19 blocked PR/артефакт, release dispatch, фінальний білінг і merge документації.
