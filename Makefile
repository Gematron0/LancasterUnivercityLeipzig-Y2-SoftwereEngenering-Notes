VENV = .venv
PYTHON = $(VENV)/bin/python

all: $(VENV) run

$(VENV):
	@echo "Creating Virtual Environment"
	python3 -m venv $(VENV)
	@echo "Downloading sub programs"
	$(PYTHON) -m pip install -r requirements.txt


run:
	@echo "Launching notebook"
	@echo "note: to close the notebook, go to termanal, press crt+c (or strg+c if german keyborde), press y, then enter"
	$(PYTHON) -m jupyter notebook --notebook-dir=Notes
