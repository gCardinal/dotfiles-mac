NVM_VERSION := v0.40.3

.PHONY: install link

install:
	brew install zplug starship awscli
	[ -d ${HOME}/.oh-my-zsh ] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
	[ -d ${HOME}/.nvm ] || PROFILE=/dev/null bash -c "$$(curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/$(NVM_VERSION)/install.sh)"

link:
	mkdir -p ${HOME}/.config ${HOME}/.claude
	ln -sf $(shell pwd)/zsh/.zshrc ${HOME}/.zshrc
	ln -sf $(shell pwd)/git/.gitconfig ${HOME}/.gitconfig
	ln -sf $(shell pwd)/starship/starship.toml ${HOME}/.config/starship.toml
	ln -sf $(shell pwd)/claude/settings.json ${HOME}/.claude/settings.json
	ln -sf $(shell pwd)/claude/CLAUDE.md ${HOME}/.claude/CLAUDE.md
