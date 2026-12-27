# Dotfiles

## Window controls

Neovim uses native `Ctrl+w` commands for window navigation, resizing, and splits. tmux's Alt shortcuts operate on tmux panes, even when Neovim is running in one.

`Space m` moves the current editor window: choose a target window by its displayed letter, then `h/j/k/l` to place the source left/below/above/right of it. With only one eligible target, selection is automatic. Only ordinary file windows in the current Neovim tab participate; floating windows, terminals, and separate Neovim processes are excluded.

Closing is deliberately separate: Neovim `q` closes a view/buffer as described below, while tmux `Prefix x` and `Alt+x` terminate the entire terminal pane, including Neovim if it is running there.

## tmux shortcut cheat sheet

See [`.tmux.conf`](.tmux.conf). `Prefix` = `Ctrl+s`, followed by the next key within **500ms**. `Alt+…` shortcuts need no prefix; uppercase letters mean **Shift** is held. The custom pane sizing and copy-mode helpers require Python 3.

### Panes, windows, and sessions

| Action | Prefix, then | Without prefix |
| --- | --- | --- |
| Focus pane left / down / up / right | `h` / `j` / `k` / `l` | `Alt+h` / `Alt+j` / `Alt+k` / `Alt+l` |
| Resize pane left / down / up / right by one cell | — | `Alt+H` / `Alt+J` / `Alt+K` / `Alt+L` |
| Swap pane left / down / up / right | `H` / `J` / `K` / `L` | — |
| Toggle pane zoom | `Ctrl+s` (i.e. press `Ctrl+s` twice) | — |
| Current pane on the right (60% width), other panes stacked on the left | `Space` | `Alt+Space` |
| Equalize widths with left/right neighbors or heights with above/below neighbors | `1` / `2` | — |
| Tile all panes | `=` | — |
| Yank the whitespace-delimited WORD under the cursor (like Vim's `yiW`) | — | `Shift+Enter` |
| Split top/bottom; new bottom pane gets 20% | `s` | `Alt+s` |
| Split left/right | `v` | `Alt+v` |
| Close current pane | `x` | `Alt+x` |
| Close all other panes in this window | `0` | `Alt+0` |
| Move pane to its own window | `b` | — |
| Move pane into another window (prompt) | `m` | — |
| New window | `t` | `Alt+t` |
| Respawn current pane (clear history) | `c` | — |
| Previous / next window | `p` / `n` | `Alt+p` / `Alt+n` |
| Select window by number | — | `Alt+1`–`Alt+9` |
| Toggle last window | `a` or `;` | `Alt+;` |
| Window tree | `w` | `Alt+w` |
| Close current window | `X` | — |
| Toggle last session | `A` | — |
| Session tree | `f` | — |
| Rename session | `.` | — |
| Enter copy mode | `Esc` or `Enter` | `Alt+[` |
| Paste tmux buffer | `P` | `Alt+]` |

Splits and new windows start in the foreground Neovim file's directory (or the directory open in Oil). Otherwise they inherit the pane's working directory. Pane focus stops at window edges. Closing panes or windows does not ask for confirmation.

### Copy mode: navigation and search

All keys below are pressed **without the prefix** while in copy mode.

| Keys | Action |
| --- | --- |
| `h` / `j` / `k` / `l` | Move cursor left / down / up / right |
| `0` / `$` | Start / end of line |
| `Ctrl+e` | Scroll down one line |
| `H` / `M` / `L` | Move to roughly 15% / 50% / 85% of the visible pane |
| `b` / `e` / `w` | Previous word start / word end / next word start; counts such as `3w` work |
| `[` / `]` | Previous / next paragraph |
| `/` / `?` | Search backward (older history) / forward (newer output) |
| `n` / `N` | Repeat search / search in the opposite direction |
| `Esc` | Clear selection; stay in copy mode |
| `q` | Exit copy mode |
| `Alt+x` | Close the current tmux pane and its process, not just copy mode |

Scrolling up with the mouse enters copy mode in normal shell output; alternate-screen or mouse-aware applications may handle scrolling themselves.

### Copy mode: selection and copying

| Keys | Action |
| --- | --- |
| `v` / `V` | Begin character / line selection |
| `Ctrl+v` | Toggle rectangle selection |
| `A` | Append to selection |
| `d` or `Ctrl+c` | Clear selection |
| `viw` / `vaw` | Select word / word with adjacent whitespace |
| `viW` | Select a whitespace-delimited WORD (Vim's `iW`) |
| `vi"` / `va"` | Select inside / around quotes; single quotes and backticks also work |
| `vi(` / `va(` | Select inside / around a balanced block; either bracket of `()`, `[]`, `{}`, `<>` works; `b` / `B` alias parentheses / braces |
| `y` | Copy active selection, staying in copy mode |
| `yy` | With no selection, copy current line |
| `yiw` / `yaw` / `yiW` | With no selection, copy word / word with whitespace / WORD |
| `yi"` / `ya"`, `yi(` / `ya(` | With no selection, copy inside / around quotes or blocks; same variants as selection |
| `D` | Copy through end of line |
| `Ctrl+j` | Copy selection without clearing it |
| `p` | Paste tmux buffer |
| `Shift+Enter` | Copy the whitespace-delimited WORD under the cursor (same as `yiW`) |
| Mouse drag / double-click / triple-click | Copy selection / word / line; clear highlight and stay in copy mode |
| Single click | Clear selection and move cursor to clicked cell |

Word objects split on punctuation (including `_`) and individual Han characters; `W` objects treat every non-blank character as one WORD. Operator yanks (`yy`, `yi…`, `ya…`) stay in copy mode and return the cursor to the first copied character.

## Neovim shortcut cheat sheet

See [`keymaps.lua`](.config/nvim/lua/config/keymaps.lua) and the [plugin configs](.config/nvim/lua/plugins/). `Leader` = `Space`; press leader sequences in Normal mode unless noted. `Alt` is Option in this Kitty setup. Neovim uses an OSC 52 clipboard and [built-in LSP completion](.config/nvim/lua/config/lsp.lua) with `basedpyright`, `clangd`, and `html` when the corresponding servers are installed.

### Insert mode

| Keys | Action |
| --- | --- |
| `Ctrl+p` / `Ctrl+n` | Move up / down |
| `Ctrl+f` / `Ctrl+b` | Move right / left one character |
| `Alt+f` / `Alt+b` | Move forward / backward one word |
| `Ctrl+a` / `Ctrl+e` | Move to line start / end |
| `Ctrl+k` | Delete through end of line |
| `Ctrl+j` | Insert newline |
| `Ctrl+h` / `Ctrl+d` | Delete backward / forward |
| `Ctrl+Space` | Leave Insert mode and begin Visual selection |
| `Esc` | Return to Normal mode and save the current file if modified |

The Emacs-style motion and editing keys also work on the command line, where `Ctrl+j` submits the command.

### Normal mode: files, windows, and buffers

| Keys | Action |
| --- | --- |
| `Space w` | Save all files (also works in Visual mode) |
| `q` | Close current window if multiple/floating; otherwise save modified file and close buffer or quit |
| `-` | Open parent directory in Oil |
| `Space m` | Choose a target editor window, then `h/j/k/l` to move beside it |
| `gv` | Restore the previous Visual selection in this buffer, including its selection type |
| `[b` / `]b` | Previous / next buffer; accepts a count |
| `[B` / `]B` | First / last listed buffer; count selects Nth from that end |
| `gb` or `gB` | Switch to alternate buffer |
| `Space bd` | Delete current buffer |
| `Esc` | Clear search highlighting and save the current file if modified |
| `gq` | Record macro (original `q` function) |
| `Ctrl+\` | Toggle floating terminal (also works in Terminal mode) |

### Normal mode: code and Git

| Keys | Action |
| --- | --- |
| `[c` / `]c` | Previous / next Git hunk (native motions in diff mode) |
| `Space gs` | Open Fugitive Git status |
| `Space gp` | Preview current Git hunk |
| `Space gb` | Show full blame for current line |
| `Space gd` | Diff current file against HEAD |
| `Q` | Toggle a native cursor at the current position; in Visual mode, add one per selected line (Neovim 0.13+) |
| `zq*` | Add cursors at all matches of the word under the cursor |
| `Ctrl+l` | Clear extra cursors |
| `gQ` | Restore the previous cursors |

### Visual and Terminal modes

| Mode | Keys | Action |
| --- | --- | --- |
| Visual | `Space <` / `Space >` | Indent left / right and keep selection |
| Visual | `J` / `K` | Move selected lines down / up and reindent |
| Visual | `q` | Return to Normal mode |
| Terminal | `Esc Esc` | Leave terminal input mode for Normal mode |

## Vim

[`.vimrc`](.vimrc) sets basic editing options and leaves Vim's default keybindings in place.

## Install / refresh

Run from the repo root:

```bash
./.install.sh
```

The script requires GNU Stow and links the repository's files into `$HOME`,
skipping paths matched by [`.stow-local-ignore`](.stow-local-ignore). If Stow
reports conflicts, move the conflicting entries aside and rerun.

The installer links `~/.gitconfig.shared` but does not edit `~/.gitconfig`.
To use the shared settings, add an `[include]` section with
`path = ~/.gitconfig.shared` before your local overrides in `~/.gitconfig`.

## fish

[fish config](.config/fish/config.fish) sets `EDITOR` and `VISUAL` to `nvim`.
Entering `b` or `nvim` with no arguments opens the current directory in Neovim.
