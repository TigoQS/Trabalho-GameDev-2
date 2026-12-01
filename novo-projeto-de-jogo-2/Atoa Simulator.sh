#!/bin/sh
printf '\033c\033]0;%s\a' Novo Projeto de Jogo2
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Atoa Simulator.x86_64" "$@"
