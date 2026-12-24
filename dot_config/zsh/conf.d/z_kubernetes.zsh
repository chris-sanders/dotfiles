# Powerlevel10k customization to show Kubernetes context
typeset -g POWERLEVEL9K_KUBECONTEXT_SHOW_ON_COMMAND='kubectl'

# Add kubectl completions and alias
if command -v kubectl > /dev/null 2>&1; then
  source <(kubectl completion zsh)
  alias k=kubectl
  compdef _kubectl k
fi

if [[ -x ~/src/automation/bin/creds ]]; then
  kprod() {
    local cfg
    cfg=$(~/src/automation/bin/creds kubeconfig production) || return
    kubectl --kubeconfig "$cfg" "$@"
  }

  kprod-admin() {
    local cfg
    cfg=$(~/src/automation/bin/creds kubeconfig production --admin) || return
    kubectl --kubeconfig "$cfg" "$@"
  }
fi
