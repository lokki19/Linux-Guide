# ✍️ Module 05 — Vim (VI) Editor Shortcuts

### Modes in VI Editor
- **Normal Mode** (default) – Used for navigation and command execution.
- **Insert Mode** – Used for text editing (press `i` to enter, `Esc` to exit).
- **Command Mode** – Used for saving, quitting, and searching (press `:` in Normal mode).

---

### Basic Navigation
- `h` – Move **left**  
- `l` – Move **right**  
- `j` – Move **down**  
- `k` – Move **up**  
- `0` – Move to the **beginning** of the line  
- `^` – Move to the **first non-blank** character of the line  
- `$` – Move to the **end** of the line  
- `w` – Move to the **next word**  
- `b` – Move to the **previous word**  
- `gg` – Move to the **start** of the file  
- `G` – Move to the **end** of the file  
- `:n` – Move to **line number `n`**  

---

### Insert Mode Shortcuts
- `i` – Insert before cursor  
- `I` – Insert at the beginning of the line  
- `a` – Append after cursor  
- `A` – Append at the end of the line  
- `o` – Open a new line below  
- `O` – Open a new line above  
- `Esc` – Exit insert mode  

---

### Editing Text
- `x` – Delete a **character**  
- `X` – Delete a **character before cursor**  
- `dw` – Delete a **word**  
- `dd` – Delete a **line**  
- `d$` – Delete from **cursor to end of line**  
- `d0` – Delete from **cursor to beginning of line**  
- `D` – Delete from **cursor to end of line**  
- `u` – **Undo** last action  
- `Ctrl + r` – **Redo** an undone change  
- `yy` – Copy (yank) a **line**  
- `yw` – Copy (yank) a **word**  
- `p` – Paste **after** the cursor  
- `P` – Paste **before** the cursor  

---

### Search and Replace
- `/pattern` – Search **forward** for a pattern  
- `?pattern` – Search **backward** for a pattern  
- `n` – Repeat last search **forward**  
- `N` – Repeat last search **backward**  
- `:%s/old/new/g` – Replace **all occurrences** of "old" with "new"  
- `:s/old/new/g` – Replace **all occurrences** in the current line  

---

### Working with Multiple Files
- `:e filename` – Open a **new file**  
- `:w` – Save file  
- `:wq` – Save and exit  
- `:q!` – Quit **without saving**  
- `:split filename` – Split screen **horizontally** and open another file  
- `:vsplit filename` – Split screen **vertically**  
- `Ctrl + w + w` – Switch between split screens  

---

### More Handy Commands
- `ciw` – change inner word · `cc` – change line · `r` – replace one char
- `.` – repeat last change · `5dd` – delete 5 lines · `3j` – move 3 down (counts work everywhere)
- `v` / `V` / `Ctrl+v` – visual char/line/block select, then `d`, `y`, `>`
- `*` – search word under cursor · `:noh` – clear highlight
- `:set number` / `:set relativenumber` – line numbers · `:syntax on`
- `ZZ` – save & quit · `:x` – save & quit
- `:w !sudo tee %` – save a file you opened without sudo

### 🆕 Modern option: Neovim
`sudo apt install neovim` — same keys as Vim plus Lua config, LSP and a big plugin ecosystem.

### 🎮 Practice interactively
Run `vimtutor` in your terminal (30-minute guided lesson), or play [Vim Adventures](https://vim-adventures.com/).

<details>
<summary>🧪 <b>Try it</b></summary>

1. Quit without saving → <details><summary>answer</summary>`Esc` then `:q!`</details>
2. Replace `foo` with `bar` everywhere → <details><summary>answer</summary>`:%s/foo/bar/g`</details>
3. Delete 3 lines → <details><summary>answer</summary>`3dd`</details>

</details>
