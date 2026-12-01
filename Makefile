.PHONY: help
help:
	@echo "Available targets:"
	@grep -E '^[a-z.A-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

.PHONY: all
all: helix nvim tmux alacritty starship gitconfig zshrc ssh ## Installs everything
 
.PHONY: helix
helix: ## Installs Helix config
	cp -r ./helix ~/.config/

.PHONY: tmux
tmux: ## Installs tmux config
	cp -r ./tmux ~/.config/

.PHONY: tmux-check
tmux-check: ## Validates tmux config in an isolated throwaway server
	tmux -L cfgcheck -f ./tmux/tmux.conf new-session -d \; kill-server

.PHONY: alacritty
alacritty: ## Installs Alacritty config
	cp -r ./alacritty ~/.config/

.PHONY: ssh
ssh: ## Installs ssh connection sharing (appends to ~/.ssh/config)
	mkdir -p -m 700 ~/.ssh/sockets
	grep -q ControlMaster ~/.ssh/config 2>/dev/null || cat ./ssh/control.conf >> ~/.ssh/config

.PHONY: starship
starship: ## Installs starship config
	cp ./starship/starship.toml ~/.config/

.PHONY: gitconfig
gitconfig: ## Installs git config
	cp ./git/gitconfig ~/.gitconfig

.PHONY: zshrc
zshrc: ## Installs zshrc config
	cp ./zsh/zshrc ~/.zshrc

.PHONY: ubuntu
ubuntu: ## Installs ubuntu scripts
	cp -r ./ubuntu/*.sh ~/.local/bin/

.PHONY: rustfmt
rustfmt: ## Installs global rustfmt config
	mkdir -p ~/.config/rustfmt
	cp ./rustfmt/rustfmt.toml ~/.config/rustfmt/rustfmt.toml
