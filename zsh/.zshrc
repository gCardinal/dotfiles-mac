# load oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

# load zplug and plugins
export ZPLUG_HOME=/opt/homebrew/opt/zplug
source $ZPLUG_HOME/init.zsh

zplug "plugins/git", from:oh-my-zsh
zplug "plugins/aws", from:oh-my-zsh
zplug "plugins/nvm", from:oh-my-zsh
zplug "MichaelAquilina/zsh-you-should-use"

# install plugins if they are not already
if ! zplug check; then
    zplug install
fi

zplug load

# load starship prompt
eval "$(starship init zsh)"

# configure nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export PATH="$HOME/.local/bin:$PATH"

# docker desktop cli (installed per-user in ~/.docker/bin)
export PATH="$HOME/.docker/bin:$PATH"
