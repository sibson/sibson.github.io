DOC_DIR=_resume
BUILD_DIR=_build
IMG_DIR=img
JEKYLL=rv run bundle exec jekyll

ASSETS=$(IMG_DIR)/marc_sibson_resume.pdf $(IMG_DIR)/marc_sibson_resume.txt

all: $(ASSETS)

$(IMG_DIR)/marc_sibson_resume.pdf: $(BUILD_DIR)/$(DOC_DIR)/marc_sibson_resume.pdf
	cp $< $@

$(IMG_DIR)/marc_sibson_resume.txt: $(DOC_DIR)/marc_sibson_resume.txt
	cp $< $@

.PHONY: install build run

install:
	rv clean-install

build:
	$(JEKYLL) build

run:
	$(JEKYLL) serve --incremental

clean::
	rm -rf .jekyll-metadata _site _build

include $(DOC_DIR)/makefile
