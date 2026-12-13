# functions.sh

# Open files, folders or URLs using the default application in the background
open() {
  xdg-open "${1:-.}" >/dev/null 2>&1 &
}

# Run yq in docker container
yq() {
  "${CONTAINER_RUNTIME:-docker}" run --rm -i -w /workdir -v "${PWD}":/workdir mikefarah/yq "$@"
}

# Run jq in docker container
jq() {
  "${CONTAINER_RUNTIME:-docker}" run --rm -i -w /workdir -v "${PWD}":/workdir ghcr.io/jqlang/jq "$@"
}

# Run hadolint in docker container
hadolint() {
  "${CONTAINER_RUNTIME:-docker}" run --rm -i hadolint/hadolint hadolint "$@"
}

# Run shellcheck in docker container
shellcheck() {
  "${CONTAINER_RUNTIME:-docker}" run --rm -i -w /mnt -v "${PWD}:/mnt" koalaman/shellcheck:stable "$@"
}

# Run kustomize in docker container
kustomize() {
  "${CONTAINER_RUNTIME:-docker}" run --rm -i -w /workdir -v "${PWD}:/workdir" registry.k8s.io/kustomize/kustomize:v5.8.1 "$@"
}

# Run terraform in docker container
# terraform() {
#   docker run --rm -i -w /workdir -v "${PWD}:/workdir" hashicorp/terraform:latest "$@"
# }

# Run terraform with shared docker socket in docker container
# terraform-docker() {
#   docker run --rm -i -v /var/run/docker.sock:/var/run/docker.sock -w /workdir -v "${PWD}:/workdir" hashicorp/terraform:latest "$@"
# }

# Run aws-cli2 in docker container
# aws() {
#   docker run --rm -it -e AWS_PROFILE -v ~/.aws:/root/.aws -v $(pwd):/aws amazon/aws-cli:latest "$@"
# }

# Run LogCLI in docker container
# Disabled: its completion setup started a container on every shell startup,
# because command -v logcli always matches the function
# logcli() {
#   docker run --rm -i --network host -w /workdir -v "${PWD}:/workdir" grafana/logcli:3.6.7 "$@"
# }
