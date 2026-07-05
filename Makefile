DOTFILES_DIR ?= $(CURDIR)
RULESYNC_ROOT := agents
RULESYNC_CONFIG := rulesync.jsonc
RULESYNC_TARGETS := codexcli,opencode,antigravity-cli,claudecode

.PHONY: init chezmoi-init agents rulesync rulesync-install rulesync-generate

init: chezmoi-init agents

chezmoi-init:
	chezmoi init --source "$(DOTFILES_DIR)"

agents: rulesync-install rulesync-generate

rulesync-install:
	cd "$(RULESYNC_ROOT)" && rulesync install --config "$(RULESYNC_CONFIG)" --update

rulesync-generate:
	rulesync generate --global --targets "$(RULESYNC_TARGETS)" --config "$(RULESYNC_ROOT)/$(RULESYNC_CONFIG)" --input-root "$(RULESYNC_ROOT)"
