TYPST ?= typst
ENTRY := slides/main.typ
OUT := dist/slides.pdf
CONTENT := slides/content.typ

.PHONY: build watch check clean refs validate-content

build:
	mkdir -p dist
	$(TYPST) compile $(ENTRY) $(OUT)

watch:
	mkdir -p dist
	$(TYPST) watch $(ENTRY) $(OUT)

check: validate-content
	mkdir -p dist
	$(TYPST) compile $(ENTRY) $(OUT)

validate-content:
	test -s $(CONTENT)
	! grep -n '#set page' $(CONTENT)
	! grep -n '#show:' $(CONTENT)

clean:
	rm -rf dist/*.pdf

refs:
	ls quick-references
