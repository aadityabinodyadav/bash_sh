When you type: <br/>
```ls ```

The full execution flow is
```
Pressing Keys
↓
Terminal sends bytes to PTY
↓
shell reads command line from stdin
↓
shell parses commands
↓
shell performs expansions
↓
shell resolves executable path
↓
shell forks process
↓
kernel creates child process
↓
child process execs binary
↓
kernel loads ELF executable
↓
program runs
↓
stdout/stderr returned to terminal
↓
shell waits for exit status
```