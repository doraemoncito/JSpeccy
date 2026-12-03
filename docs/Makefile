SPHINXOPTS          ?=
PYTHON              ?= python3
VENV_DIR            ?= .venv-docs
SPHINXBUILD         ?= $(VENV_DIR)/bin/sphinx-build
SOURCEDIR           = .
BUILDDIR            = _build

.DEFAULT_GOAL := help

$(VENV_DIR)/bin/python:
	uv venv "$(VENV_DIR)" --python $(PYTHON)

$(VENV_DIR)/.deps-installed: $(VENV_DIR)/bin/python pyproject.toml
	UV_PROJECT_ENVIRONMENT="$(abspath $(VENV_DIR))" uv sync --project .
	touch $(VENV_DIR)/.deps-installed

help: $(VENV_DIR)/.deps-installed
	$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)"

.PHONY: help Makefile

# Keep the generic Sphinx target rule from treating project metadata as a target.
pyproject.toml: ;

%: Makefile $(VENV_DIR)/.deps-installed
	$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)"
