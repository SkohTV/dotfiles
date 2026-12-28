#!/usr/bin/env bash


fn_home() {
  zellij attach home || zellij --session home --new-session-with-layout home 
}

fn_nvim() {
  zellij attach nvim || zellij --session nvim --new-session-with-layout nvim 
}

fn_agent() {
  zellij attach agent || zellij --session agent --new-session-with-layout agent
}

fn_main() {
  zellij attach main || zellij --session main --new-session-with-layout main 
}

fn_tmp() {
  zellij attach tmp || zellij --session tmp --new-session-with-layout tmp 
}

case "$1" in
  "home") fn_home ;;
  "nvim") fn_nvim ;;
  "agent") fn_agent ;;
  "main") fn_main ;;
  "tmp") fn_tmp ;;
esac
