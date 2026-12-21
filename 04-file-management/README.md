# 🗂️ Module 04 — File Management

<img src="../assets/demo-files.gif" alt="file management demo" width="100%"/>

### Navigation & basics
| # | Command | What it does |
|---|---------|--------------|
| 1 | `ls -lah` | List all files, long format, human sizes |
| 2 | `cd /path` · `cd ~` · `cd -` | Change dir · home · previous dir |
| 3 | `pwd` | Print working directory |
| 4 | `mkdir -p a/b/c` | Create directories (with parents) |
| 5 | `rmdir dir` | Remove **empty** directory |
| 6 | `rm file` | Delete a file |
| 7 | `rm -r dir` | Delete folder recursively ⚠️ no recycle bin |
| 8 | `cp a b` | Copy file |
| 9 | `cp -r d1 d2` | Copy directory |
| 10 | `mv old new` | Move / rename |
| 11 | `touch file` | Create empty file / update timestamp |
| 12 | `ln -s target link` | Symbolic link |

### Viewing & editing
| # | Command | What it does |
|---|---------|--------------|
| 13 | `cat file` | Print a file |
| 14 | `tac file` | Print in reverse |
| 15 | `less file` | Scrollable viewer (`q` quits, `/text` searches) |
| 16 | `head -n 10 file` | First 10 lines |
| 17 | `tail -n 10 file` · `tail -f` | Last 10 lines · follow live |
| 18 | `nano file` | Beginner editor |
| 19 | `vim file` | Powerful editor → [Module 05](../05-vim-editor/) |
| 20 | `echo 'Hi' > f` · `>> f` | Overwrite · append |

> `more` still exists but `less` is better.

### 🔍 Finding things
```bash
find /var/log -name "*.log" -mtime -1     # modified in last day
find . -type f -size +100M                # big files
grep -rn "error" /var/log/                # search inside files
grep -i -E "warn|fail" app.log            # case-insens., regex
which python3 ; type ls                   # where's a command?
locate nginx.conf                         # fast DB search (updatedb)
```

### 🔗 Pipes & redirection
```bash
ls -l | wc -l                 # count entries
cat access.log | sort | uniq -c | sort -nr | head   # top repeats
command > out.txt 2> err.txt  # split stdout / stderr
command &> all.txt            # both to one file
command 2>/dev/null           # hide errors
```

### 📦 Archives & compression
```bash
tar -czvf backup.tar.gz dir/     # create
tar -xzvf backup.tar.gz          # extract
tar -tf backup.tar.gz            # list contents
zip -r a.zip dir/ ; unzip a.zip
```

### 🌈 Wildcards
`*` any chars · `?` one char · `[a-c]` range · `{a,b}` alternatives → `cp file.{txt,bak}`

<details>
<summary>🧪 <b>Try it</b></summary>

1. Create `lab/a/b/c` in one command → <details><summary>answer</summary>`mkdir -p lab/a/b/c`</details>
2. Find all `.conf` files under `/etc` → <details><summary>answer</summary>`find /etc -name "*.conf"`</details>
3. Show the last 20 lines of a log and keep following → <details><summary>answer</summary>`tail -n 20 -f file.log`</details>

</details>
