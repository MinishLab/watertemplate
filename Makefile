.PHONY: help install install-no-pre-commit test lint typecheck fix pre-commit

help:
	@echo "Available targets:"
	@echo "  install                Install all dependencies and pre-commit hooks"
	@echo "  install-no-pre-commit  Install all dependencies"
	@echo "  test                   Run tests"
	@echo "  lint                   Run ruff and pydoclint"
	@echo "  typecheck              Run mypy"
	@echo "  fix                    Auto-fix lint and formatting issues"
	@echo "  pre-commit             Run all pre-commit hooks"

install: install-no-pre-commit
	uv run pre-commit install

install-no-pre-commit:
	uv sync --all-extras

test:
	uv run pytest

lint:
	uv run ruff check PACKAGE/ tests/
	uv run ruff format --check PACKAGE/ tests/
	uv run pydoclint PACKAGE/

typecheck:
	uv run mypy PACKAGE/

fix:
	uv run ruff check --fix PACKAGE/ tests/
	uv run ruff format PACKAGE/ tests/

pre-commit:
	uv run pre-commit run --all-files
