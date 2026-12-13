# SNC4 against Quadrant deck: figures and tables from the processed CSVs, then the PDF and PNG previews.
PYTHON ?= $(HOME)/University/hw-bench/.venv/bin/python

.PHONY: all plots pdf render clean

all: plots pdf render

plots:
	$(PYTHON) plots.py

pdf:
	SOURCE_DATE_EPOCH=1797120000 tectonic -X compile -Z deterministic-mode main.tex

render:
	rm -rf render && mkdir -p render
	pdftoppm -r 80 -png main.pdf render/s

clean:
	rm -rf render main.aux main.log main.nav main.out main.snm main.toc main.vrb
