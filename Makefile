# Build the business plan: make (PDF in build/), make clean
MAIN = main
OUT  = build

all: $(OUT)/$(MAIN).pdf

$(OUT)/$(MAIN).pdf: $(MAIN).tex refs.bib $(wildcard sections/*.tex)
	mkdir -p $(OUT)
	pdflatex -interaction=nonstopmode -output-directory=$(OUT) $(MAIN)
	BIBINPUTS=.: bibtex $(OUT)/$(MAIN)
	pdflatex -interaction=nonstopmode -output-directory=$(OUT) $(MAIN)
	pdflatex -interaction=nonstopmode -output-directory=$(OUT) $(MAIN)

clean:
	rm -rf $(OUT)

.PHONY: all clean

# Rebuild on every save (needs entr): make watch
watch:
	ls $(MAIN).tex refs.bib sections/*.tex | entr -c $(MAKE)

view: all
	xdg-open $(OUT)/$(MAIN).pdf >/dev/null 2>&1 &

.PHONY: watch view
