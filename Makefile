TYPST ?= typst
ENTRY := slides/main.typ
OUT := dist/slides.pdf
CONTENT := slides/content.typ
FONT_PATH := assets/fonts
ICON_PATH := assets/icons
NOTO_CJK_BASE := https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/OTF/Japanese
LUCIDE_STATIC_VERSION ?= 1.17.0
LUCIDE_BASE := https://cdn.jsdelivr.net/npm/lucide-static@$(LUCIDE_STATIC_VERSION)
ICONS ?= arrow-right check-circle circle-alert clock database file-text lightbulb list-check presentation search settings target trending-up users x-circle

.PHONY: build watch check clean refs validate-content fonts fonts-list icons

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

icons:
	mkdir -p $(ICON_PATH)
	test -f $(ICON_PATH)/LICENSE || curl -fL -o $(ICON_PATH)/LICENSE $(LUCIDE_BASE)/LICENSE
	for icon in $(ICONS); do test -f $(ICON_PATH)/$$icon.svg || curl -fL -o $(ICON_PATH)/$$icon.svg $(LUCIDE_BASE)/icons/$$icon.svg; done

clean:
	rm -rf dist/*.pdf

refs:
	ls quick-references

fonts-list:
	$(TYPST) fonts --font-path $(FONT_PATH)
