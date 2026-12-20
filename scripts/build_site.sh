#!/usr/bin/env bash
# SPDX-License-Identifier: LicenseRef-MITNC-1.0
# Copyright (c) 2026 ha0c9

set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
site="${root}/_site"
rm -rf "$site"
mkdir -p "$site/reports"
cp -a "$root/web/." "$site/"
if [[ -d "$root/docs/reports" ]]; then
  cp -a "$root/docs/reports/." "$site/reports/"
fi
echo "built $site"
