#
# Settings
#

SOURCE_DIRS = podload
BUILD_DIR = build
LINTER_CONFIGS = https://gitlab.confirm.ch/confirm/dev-configs/-/raw/main/linter
PYPI_INDEX = https://pypi.confirm.ch/

.PHONY: build

#
# Cleanup
#

clean: clean-cache clean-test clean-build clean-venv

clean-cache:
	find . -name '__pycache__' -delete

clean-test:
	rm -vf .coverage coveragerc .isort.cfg .pylintrc tox.ini

clean-build:
	rm -vrf $(BUILD_DIR) .eggs *.egg-info

clean-venv:
	rm -vrf .venv

#
# Install
#

venv:
	python3 -m venv .venv

develop:
	pip3 install -i $(PYPI_INDEX) -e .[develop]

install:
	pip3 install -i $(PYPI_INDEX) .

#
# Development
#

isort:
	curl -sSfLo .isort.cfg $(LINTER_CONFIGS)/isort.cfg
	isort $(SOURCE_DIRS)

#
# Test
#

test-commits:
	git tools validate

test-isort:
	curl -sSfLo .isort.cfg $(LINTER_CONFIGS)/isort.cfg
	isort -c --diff $(SOURCE_DIRS)

test-pycodestyle:
	curl -sSfLo tox.ini $(LINTER_CONFIGS)/tox.ini
	pycodestyle $(SOURCE_DIRS)

test-pylint:
	curl -sSfLo .pylintrc $(LINTER_CONFIGS)/pylintrc
	pylint $(SOURCE_DIRS)

test: test-commits test-isort test-pycodestyle test-pylint

#
# Build
#

package:
	python3 -mbuild -o $(BUILD_DIR)

build: package
