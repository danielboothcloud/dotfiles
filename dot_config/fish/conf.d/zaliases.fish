alias vi="nvim"
alias pm="pnpm"
alias dotfiles="chezmoi"
alias cursor="cursor-agent"
alias ll="eza --color=always --long --git --icons=always --no-user"
alias ls="eza --color=always --long --git --no-filesize --icons=always --no-time --no-user --no-permissions"
alias cat="bat --paging never --style=changes --theme base16"
alias less="bat --paging always --style=changes --theme base16"
alias top="btop"
alias todo="tuxedo"
alias pi="pi-bolt"

alias assume="source (brew --prefix)/bin/assume.fish"

status is-interactive; or exit 0

abbr -e gup
# kb → kubectl lives in kube_prompt.fish (also reveals the starship k8s segment)
abbr -a tf "terraform"
abbr -a mk "minikube"
abbr -a tpe "telepresence"
abbr -a px "pnpm dlx"
abbr -a zj "zellij"
