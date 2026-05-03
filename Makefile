UV=uv

.PHONY: install test format clean

install:
	$(UV) sync --group dev

test:
	$(UV) run pytest tests/unit --maxfail=1

format:
	$(UV) run black .
	$(UV) run isort .

clean:
	rm -rf .venv .pytest_cache .mypy_cache .ruff_cache .coverage
	find . -type d -name "__pycache__" -prune -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
