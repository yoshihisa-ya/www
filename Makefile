PYTHON ?= python3
VENV   ?= .venv
BIN    := $(VENV)/bin
ADDR   ?= localhost:8000

.PHONY: help venv serve build check clean distclean

help: ## このヘルプを表示
	@grep -E '^[a-z]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

$(BIN)/zensical: requirements.txt
	$(PYTHON) -m venv $(VENV)
	$(BIN)/pip install -q --upgrade pip
	$(BIN)/pip install -q -r requirements.txt
	@touch $@

venv: $(BIN)/zensical ## venv を作成し依存をインストール

serve: venv ## ローカルでプレビュー (ADDR=host:port で変更可)
	$(BIN)/zensical serve -a $(ADDR) -o

build: venv ## site/ にビルド
	$(BIN)/zensical build --clean

check: venv ## CI と同じ strict ビルド
	$(BIN)/zensical build --clean --strict

clean: ## ビルド成果物を削除
	rm -rf site .cache

distclean: clean ## venv も削除
	rm -rf $(VENV)
