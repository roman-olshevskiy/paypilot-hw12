# ДЗ12 · CI Quality Gate + Gate Policy

Етап: безкоштовна підготовка; live-виклики ще не дозволені для цього ДЗ.

- [Поточні докази та прогноз](docs/gate-evidence.md).
- [Інтеграція L12/L13](docs/integration-notes.md).
- [Офлайн-тести та dry-run](reports/preparation.html).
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

Поточний workflow — лише smoke, без ключів і без запуску агента. Це проміжний етап, не фінальний daily/release gate. Звичайний запуск eval без --dry-run звертається до моделі й поки не виконується.

CI-скрипт ci_prepare_dependencies.sh призначений для нового workspace: він відмовляється змінювати наявні каталоги. ci_bootstrap_stand.sh буде потрібний лише для погодженого live-етапу; локально поверх робочого стенду його не запускати, бо він створює .env.
