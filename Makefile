QUARTO ?= quarto
BOOK_ROOT := .
VERSION_FILE := VERSION

.PHONY: help preview render render-html render-pdf clean bump-patch

help:
	@printf '%s\n' \
		'make preview      Start live HTML preview server' \
		'make render       Render HTML and PDF outputs' \
		'make render-html  Render the HTML book only' \
		'make render-pdf   Bump patch version and render the PDF book only' \
		'make clean        Remove generated output'

preview:
	$(QUARTO) preview $(BOOK_ROOT)

render:
	$(QUARTO) render $(BOOK_ROOT)

render-html:
	$(QUARTO) render $(BOOK_ROOT) --to html

bump-patch:
	@current="$$(cat $(VERSION_FILE) 2>/dev/null || printf '%s' '0.0.0')"; \
	case "$$current" in \
		[0-9]*.[0-9]*.[0-9]*) ;; \
		*) printf '%s\n' "Invalid version in $(VERSION_FILE): $$current" >&2; exit 1 ;; \
	esac; \
	major="$${current%%.*}"; \
	rest="$${current#*.}"; \
	minor="$${rest%%.*}"; \
	patch="$${current##*.}"; \
	next="$$major.$$minor.$$((patch + 1))"; \
	printf '%s\n' "$$next" > $(VERSION_FILE); \
	printf '%s\n' "Bumped PDF version to $$next"

render-pdf: bump-patch
	$(QUARTO) render $(BOOK_ROOT) --to pdf

clean:
	rm -rf _site
