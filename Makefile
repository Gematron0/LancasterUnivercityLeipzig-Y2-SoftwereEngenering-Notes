VENV = .venv

ifeq ($(OS),Windows_NT)
	PYTHON = $(VENV)/Scripts/python.exe
	SYS_PYTHON = python
else
	PYTHON = $(VENV)/bin/python
	SYS_PYTHON = python3
endif

all: $(VENV) run

$(VENV):
	@echo "Creating Virtual Environment"
	$(SYS_PYTHON) -m venv $(VENV)
	@echo "Downloading sub programs"
	$(PYTHON) -m pip install -r requirements.txt

.PHONY: all run

run:
	@echo "Launching notebook"
	@echo "note: to close the notebook, go to terminal, press ctrl+c (or strg+c if german keyboard), press y, then enter"
	$(PYTHON) -m jupyter notebook --notebook-dir=Notes