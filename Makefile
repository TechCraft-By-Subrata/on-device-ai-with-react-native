QUARTO ?= quarto
BOOK_ROOT := .

.PHONY: help preview render render-html render-pdf clean

help:
	@printf '%s\n' \
		'make preview      Start live HTML preview server' \
		'make render       Render HTML and PDF outputs' \
		'make render-html  Render the HTML book only' \
		'make render-pdf   Render the PDF book only' \
		'make clean        Remove generated output'

preview:
	$(QUARTO) preview $(BOOK_ROOT)

render:
	$(QUARTO) render $(BOOK_ROOT)

render-html:
	$(QUARTO) render $(BOOK_ROOT) --to html

render-pdf:
	$(QUARTO) render $(BOOK_ROOT) --to pdf

clean:
	rm -rf _site
