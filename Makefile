TYPST ?= typst
ENTRY := slides/main.typ
OUT := dist/slides.pdf
CONTENT := slides/content.typ
FONT_PATH := assets/fonts
NOTO_CJK_BASE := https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/OTF/Japanese

.PHONY: build watch check clean refs validate-content fonts fonts-list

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

fonts:
	mkdir -p $(FONT_PATH)
	test -f $(FONT_PATH)/NotoSansCJKjp-Regular.otf || curl -L -o $(FONT_PATH)/NotoSansCJKjp-Regular.otf $(NOTO_CJK_BASE)/NotoSansCJKjp-Regular.otf
	test -f $(FONT_PATH)/NotoSansCJKjp-Bold.otf || curl -L -o $(FONT_PATH)/NotoSansCJKjp-Bold.otf $(NOTO_CJK_BASE)/NotoSansCJKjp-Bold.otf

clean:
	rm -rf dist/*.pdf

refs:
	ls quick-references

fonts-list:
	$(TYPST) fonts --font-path $(FONT_PATH)
