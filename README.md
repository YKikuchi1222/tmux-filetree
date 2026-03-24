# Tmux-FileTree

Simple, non-intrusive dynamic file tree which always tracks
your active tmux pane. You can install it however you want,
all you have to do is to run the main program in any tmux pane
and it will begin tracking your active pane working directory.

![File tree demo animation](demonstration.gif)

See the [manual](man/tmux-filetree.adoc) for more information.

## Installing

Installation is not necessary, but is recommended.

Run `make install` to install tmux-filetree. You can set the
environment variable `PREFIX` to customize installation
directory.

Running tmux-filetree requires any version of Lua or LuaJit on
the path. The installer will detect the most preferable Lua
version and use it to launch tmux-filetree.

## Requirements

- `tmux`
- `tree`
- `lua` or `luajit` (for example `lua5.4`, `lua5.3`, `lua5.2`, `lua5.1`)

tmux-filetree tracks the active pane path via tmux format variables,
so it works on Linux and macOS as long as the required commands are
available.
