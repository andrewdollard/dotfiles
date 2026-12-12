#! /usr/bin/env bash

dotfiles_dir=$(cd "$(dirname "$0")"; pwd)

for file in $(ls -d home/.??*); do
  base=$(basename "$file")
  mv "${HOME}/${base}" "${HOME}/${base}.old"
  ln -s "${dotfiles_dir}/${file}" "${HOME}/${base}"
done

for file in $(ls -d scripts/*); do
  base=$(basename "$file")
  mv "/usr/local/bin/${base}" "/usr/local/bin/${base}.old"
  ln -s "${dotfiles_dir}/${file}" "/usr/local/bin/${base}"
done

# Harness-agnostic agent config: agents/ is the single source of truth,
# symlinked into each harness's config location
agent_links=(
  "agents/AGENTS.md:${HOME}/.config/opencode/AGENTS.md"
  "agents/skills:${HOME}/.config/opencode/skills"
  "opencode/opencode.json:${HOME}/.config/opencode/opencode.json"
  "agents/AGENTS.md:${HOME}/.claude/CLAUDE.md"
  "agents/skills:${HOME}/.claude/skills"
)

for link in "${agent_links[@]}"; do
  src="${dotfiles_dir}/${link%%:*}"
  dest="${link#*:}"
  mkdir -p "$(dirname "$dest")"
  mv "$dest" "${dest}.old" 2>/dev/null
  ln -s "$src" "$dest"
done

vim -c 'PlugInstall' -c 'PlugUpdate' -c 'qa'
