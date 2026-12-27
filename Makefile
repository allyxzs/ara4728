CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4728-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4728 demo
grafico:
	./bin/ara4728 grafico assets/grafico.svg
serve:
	./bin/ara4728 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4728 demo
	./bin/ara4728 grafico /tmp/ara4728-grafico.svg
	diff assets/grafico.svg /tmp/ara4728-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4728-bin
clean:
	rm -f bin/ara4728-bin
