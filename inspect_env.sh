#!/bin/bash

echo "--- USER INFO ---"
echo "Current User: $(whoami)"
echo ""

echo "--- SHELL INFO ---"
echo "Shell Name: $SHELL"
echo "Shell Version: $BASH_VERSION"
echo ""

echo "--- PROCESS INFO ---"
echo "Current PID (Process ID): $$"
echo "Parent PID (PPID): $PPID"
echo ""

echo "--- TERMINAL INFO ---"
echo "TTY Device: $(tty)"
echo "Terminal Type: $TERM"
echo ""

echo "--- INTERACTIVITY ---"
if [[ $- == *i* ]]; then
    echo "Is this shell interactive? Yes"
else
    echo "Is this shell interactive? No"
fi
echo ""

echo "--- PATH DIRECTORIES ---"
echo "$PATH" | tr ':' '\n'
echo ""

echo "--- PROCESS TREE SNIPPET ---"
if command -v pstree >/dev/null 2>&1; then
    pstree -ps $$
else
    echo "pstree command not found. Falling back to ps..."
    ps -efj | grep -E "PID|$$" | grep -v grep
fi