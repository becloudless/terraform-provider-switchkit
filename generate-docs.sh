#!/usr/bin/env bash
# Generates the documentation of the provider (docs/), the one the Terraform
# and the OpenTofu registries show, from the schema of the provider and from
# examples/.
#
# Do not edit docs/ by hand: describe an attribute in its `Description` in
# internal/provider, an example in examples/, then run this script. The CI runs
# it on every release, so docs/ always matches the code of the release.
#
# tfplugindocs is fetched on demand through `go run` (it downloads a terraform
# binary to read the schema, the network is needed).
#
# Usage:
#   ./generate-docs.sh

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

TFPLUGINDOCS_VERSION="v0.25.0"

go run "github.com/hashicorp/terraform-plugin-docs/cmd/tfplugindocs@${TFPLUGINDOCS_VERSION}" generate \
  --provider-name switchkit \
  --rendered-provider-name switchkit
