TYPST ?= typst
ENTRY := slides/main.typ
OUT := dist/slides.pdf
CONTENT := slides/content.typ
FONT_PATH := assets/fonts

.PHONY: build watch check validate-content clean refs

build:
	mkdir -p dist
	$(TYPST) compile --root . --font-path $(FONT_PATH) $(ENTRY) $(OUT)

watch:
	mkdir -p dist
	$(TYPST) watch --root . --font-path $(FONT_PATH) $(ENTRY) $(OUT)

check: validate-content
	mkdir -p dist
	$(TYPST) compile --root . --font-path $(FONT_PATH) $(ENTRY) $(OUT)

validate-content:
	test -s $(CONTENT)
	! grep -n '#set page' $(CONTENT)
	! grep -n '#show:' $(CONTENT)

clean:
	rm -rf dist/*.pdf

refs:
	ls quick-references
