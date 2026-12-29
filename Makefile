VENV = .venv

ifeq ($(OS),Windows_NT)
	PYTHON = $(VENV)/Scripts/python.exe
	SYS_PYTHON = python
	ACTIVATE = $(VENV)\Scripts\activate.bat
else
	PYTHON = $(VENV)/bin/python
	SYS_PYTHON = python3
	ACTIVATE = . $(VENV)/bin/activate
endif

all: $(VENV) run

$(VENV):
	@echo "Creating Virtual Environment"
	$(SYS_PYTHON) -m venv $(VENV)
	@echo "Downloading sub programs"
	$(PYTHON) -m pip install -r requirements.txt

.PHONY: all run shell

run:
	@echo "Launching notebook"
	@echo "note: to close the notebook, go to terminal, press ctrl+c (or strg+c if german keyboard), press y, then enter"
	$(PYTHON) -m jupyter nbconvert --clear-output --inplace Notes/*.ipynb && $(PYTHON) -m jupyter notebook --notebook-dir=Notes

shell: $(VENV)
	@echo "Entering virtual environment (type 'exit' to leave)..."
ifeq ($(OS),Windows_NT)
	cmd /k "$(ACTIVATE)"
else
	bash --rcfile <(echo '. ~/.bashrc; $(ACTIVATE)')
endif