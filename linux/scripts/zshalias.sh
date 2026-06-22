#!/bin/bash
COPY_CMD="wl-copy"
# COPY_CMD="xclip -selection clipboard"
# COPY_CMD="pbcopy"

ZSHRC="$HOME/.config/zsh/aliases.zsh"

# Extraer aliases del .zshrc
alias_list=$(grep "^alias " "$ZSHRC" | sed "s/^alias //" | awk -F= '{
    gsub("\x27","",$2)
    gsub("\"","",$2)
    printf "%-20s → %s\n", $1, $2
}')

if [ -z "$alias_list" ]; then
    echo "⚠️  No se encontraron aliases en $ZSHRC"
    exit 1
fi

styled_list=$(echo "$alias_list" | awk -F'→' '{
    printf "\033[38;5;212;1m%-20s\033[0m → \033[38;5;250m%s\033[0m\n", $1, $2
}')

# chosen=$(echo "$styled_list" | gum filter --height 20 --ansi)
chosen=$(echo "$alias_list" | gum filter --height 20)
if [ -n "$chosen" ]; then
    alias_name=$(echo "$chosen" | awk -F'→' '{print $1}' | sed 's/\x1b\[[0-9;]*m//g' | tr -d ' ')
    echo -n "$alias_name" | $COPY_CMD
    echo "✅ Alias copiado: $alias_name"
fi
