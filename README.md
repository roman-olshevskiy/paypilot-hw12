# ДЗ12 · CI Quality Gate + Gate Policy

Етап: live daily, заблокований D19 PR та release/deploy перевірені; фінальні документи й білінг у роботі.

- [Поточні докази та прогноз](docs/gate-evidence.md).
- [Інтеграція L12/L13](docs/integration-notes.md).
- [Поточні результати](reports/test-report.html).
- [Початкові офлайн-тести та dry-run](reports/preparation.html).
- [Оригінальний README L13](sources/L13-README.md).

## Локальна офлайн-перевірка

Потрібні Docker, стендовий код 74f1995 та ДЗ10 fb90dde. У локальній ігнорованій .env:

```dotenv
STAND_DIR=../paypilot-stand-shared
L11_DIR=../paypilot-hw10
JUDGE_BACKEND=ollama
JUDGE_MODEL=qwen2.5:7b
OLLAMA_URL=http://host.docker.internal:11434
```

```powershell
docker compose build eval
docker compose run --rm --entrypoint pytest eval tests -q
docker compose run --rm -e SET=l03 -e GATE=daily eval --dry-run
docker compose run --rm -e SET=l03 -e GATE=release eval --dry-run
```

Поточний workflow має daily/release/deploy. Звичайний eval та CI daily звертаються до платної моделі агента; dry-run і step-тести не викликають її. Release використовує локального суддю, але агент залишається платним.

CI-скрипт ci_prepare_dependencies.sh призначений для нового workspace: він відмовляється змінювати наявні каталоги. ci_bootstrap_stand.sh використовується live CI; локально поверх робочого стенду його не запускати, бо він створює .env.

[Gate Policy](docs/gate-policy.md) · [Поточні витрати](reports/execution-summary.json). Для live CI потрібен Repository secret ANTHROPIC_API_KEY, локальна .env з ключами не комітиться.
