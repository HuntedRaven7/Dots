#!/usr/bin/env bash
# Syntax/placement checks for Dots. Run: bash scripts/validate.sh
set -euo pipefail
cd "$(dirname "$0")/.."

bash -n install.sh scripts/*.sh
bash -n bash/.bashrc
command -v zsh >/dev/null 2>&1 && zsh -n zsh/.zshrc

python3 - <<'PY'
import json, pathlib, re, sys, tomllib
root = pathlib.Path(".")
for p in sorted(root.rglob("*")):
    if ".git" in p.parts or not p.is_file():
        continue
    if p.suffix == ".json":
        json.loads(p.read_text())
    elif p.suffix == ".toml":
        tomllib.loads(p.read_text())
# Brewfile: no duplicate brew/cask entries
seen = set()
for line in pathlib.Path("homebrew/Brewfile").read_text().splitlines():
    m = re.match(r'\s*(brew|cask)\s+"([^"]+)"', line)
    if m:
        if m.groups() in seen:
            sys.exit(f"duplicate Brewfile entry: {m.group(0).strip()}")
        seen.add(m.groups())
# Stow placement
for p in ["mise/.config/mise/config.toml", "starship/.config/starship.toml", "git/.gitconfig"]:
    assert pathlib.Path(p).is_file(), f"missing stow path {p}"
for p in ["mise/config.toml", "starship/starship.toml"]:
    assert not pathlib.Path(p).exists(), f"misplaced config still present: {p}"
print("python checks ok")
PY

if command -v node >/dev/null 2>&1; then
  find . -name '*.js' -not -path './.git/*' -exec node --check {} \;
fi
if command -v luac >/dev/null 2>&1; then
  find . -name '*.lua' -not -path './.git/*' -exec luac -p {} \;
fi
if command -v stow >/dev/null 2>&1; then
  tmp="$(mktemp -d)"
  stow -n -t "$tmp" bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship
  rm -rf "$tmp"
fi
grep -q "^setup-all:" Justfile
echo "validate ok"
