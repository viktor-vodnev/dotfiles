# complete.sh

# GH CLI
command -v gh >/dev/null 2>&1 && eval "$(gh completion -s bash)"

# AWS CLI 2
command -v aws_completer >/dev/null 2>&1 && complete -C aws_completer aws

# kubectl
command -v kubectl >/dev/null 2>&1 && source <(kubectl completion bash)

# Helm
command -v helm >/dev/null 2>&1 && source <(helm completion bash)

# tenv
command -v tenv >/dev/null 2>&1 && source <(tenv completion bash)

# Hetzner Cloud CLI
command -v hcloud >/dev/null 2>&1 && source <(hcloud completion bash)

# LogCLI (uses the docker wrapper defined in 03_functions.sh)
# command -v logcli >/dev/null 2>&1 && eval "$(logcli --completion-script-bash 2>/dev/null)"
