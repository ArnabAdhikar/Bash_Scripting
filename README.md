# Bash Scripting Reference & Utilities

A curated repository of Bash shell scripts and command references designed to demonstrate core scripting concepts, system monitoring, file/directory manipulation, flow control, and string operations.

---

## 📂 Repository Structure

The repository consists of the following utility scripts and reference documents:

| File Name | Description | Key Concepts Covered |
| :--- | :--- | :--- |
| [`advanced1.sh`](file:///C:/Bash_Scripting/advanced1.sh) | Node health check and system performance monitor. | Debugging, pipe safety, system metrics (`df`, `free`, `nproc`, `ps`, `awk`). |
| [`first-shell.sh`](file:///C:/Bash_Scripting/first-shell.sh) | Environment details diagnostic script. | Built-in environment variables (`$USER`, `$HOME`, `$PWD`, `$SHELL`). |
| [`ifelse.sh`](file:///C:/Bash_Scripting/ifelse.sh) | Conditional logic demo script. | Numerical comparison operators (`-gt`), branching syntax. |
| [`loops.sh`](file:///C:/Bash_Scripting/loops.sh) | For-loop sequence counter. | Sequence expansion (`{1..20}`), loop formatting. |
| [`sample.sh`](file:///C:/Bash_Scripting/sample.sh) | Custom range divisibility filter (FizzBuzz logic). | Loop boundaries, logical `OR` (`||`), logical `AND` (`&&`), modulo operator (`expr`). |
| [`sample2.sh`](file:///C:/Bash_Scripting/sample2.sh) | Character counter within a string. | String assignment, here-strings (`<<<`), output line counting (`wc -l`). |
| [`second-shell.sh`](file:///C:/Bash_Scripting/second-shell.sh) | Basic automated directory and file builder. | Automation, directory navigation, empty file instantiation. |
| [`commands.txt`](file:///C:/Bash_Scripting/commands.txt) | Bash and network diagnostic command cheat-sheet. | Core Linux commands, network queries, signal traps. |

---

## 🛠️ File Breakdown & Implementation Details

### 1. 🖥️ Node Health Monitor: [`advanced1.sh`](file:///C:/Bash_Scripting/advanced1.sh)
This script performs a quick diagnosis of the local node's hardware resource availability and retrieves active login process identifiers.

#### Code Snippet
```bash
#!/bin/bash

set -x
# exit the script when there is an error
set -e
# exit the script when there is an error in a pipe command
set -o pipefail

df -h
echo "Memory Usage:"
free -g
echo "No of cpu cores:"
nproc

# get only the process id of login process
ps -ef | grep login | awk -F" " '{print $2}'
```

#### Core Concepts Explored
* **Safety Flags (`set` directives):**
  * `set -x`: Prints commands and their arguments as they are executed (highly useful for debugging).
  * `set -e`: Instantly aborts script execution if any command exits with a non-zero status.
  * `set -o pipefail`: Prevents errors in piped commands from being masked. If any command in a pipe fails, the entire pipe command returns that non-zero exit status.
* **System Metrics:**
  * `df -h`: Shows disk usage in human-readable formats (e.g., GB, MB).
  * `free -g`: Inspects free and used memory statistics in Gigabytes.
  * `nproc`: Outputs the number of CPU processing units available to the operating system.
* **Pipeline Pattern Scanning:**
  * `ps -ef | grep login | awk -F" " '{print $2}'`: Fetches all system processes, filters those matching "login", and processes the columns using `awk` split on whitespace (`-F" "`) to extract the second column (Process ID / PID).

---

### 2. 🌍 Environment Inspector: [`first-shell.sh`](file:///C:/Bash_Scripting/first-shell.sh)
A quick script displaying important environment properties for the current execution user space.

#### Code Snippet
```bash
#!/bin/bash

echo "my name is $USER"
echo "my home directory is $HOME"
echo "my current working directory is $PWD"
echo "my shell is $SHELL"
```

#### Core Concepts Explored
* **System Environment Variables:** Uses variables automatically configured and maintained by the OS shell:
  * `$USER`: The name of the logged-in user.
  * `$HOME`: Path to the current user's home directory.
  * `$PWD`: Path to the active working directory.
  * `$SHELL`: Path to the default command interpreter binary.

---

### 3. ⚖️ Numeric Comparison Branching: [`ifelse.sh`](file:///C:/Bash_Scripting/ifelse.sh)
This script illustrates the structural setup for binary selection blocks (if/else) using numeric evaluation tags.

#### Code Snippet
```bash
#!/bin/bash

a=4
b=10

if [ $a -gt $b ]
then
    echo "$a is greater than $b"
else
    echo "$a is less than or equal to $b"
fi
```

#### Core Concepts Explored
* **Variable Definition:** Shell variables are defined without spaces around the `=` operator (e.g., `a=4`).
* **Condition Test Brackets:** The `[ condition ]` syntax (a wrapper for the `test` command) requires spaces immediately inside the brackets.
* **`-gt` Operator:** Represents "greater than" for integer comparison. (Equivalent comparisons include `-lt` for less than, `-eq` for equal, and `-ne` for not equal).

---

### 4. 🔄 Sequential Iterator: [`loops.sh`](file:///C:/Bash_Scripting/loops.sh)
A single-line iterator that prints numbers within a fixed numerical range.

#### Code Snippet
```bash
#!/bin/bash

for i in {1..20}; do echo $i; done
```

#### Core Concepts Explored
* **Range Expansion (`{start..end}`):** Generates a sequence of integers sequentially from `1` through `20`.
* **Single-line loops:** Combines the loop condition statement, action body, and terminator using semicolons (`do ...; done`).

---

### 5. 🧮 Custom Divisibility Checker: [`sample.sh`](file:///C:/Bash_Scripting/sample.sh)
A more complex loop demonstrating custom mathematical evaluations. It outputs numbers from 1 to 100 that are divisible by either 3 or 5, but *not* both (i.e., not divisible by 15).

#### Code Snippet
```bash
#!/bin/bash

for i in {1..100}; do
    if ([ `expr $i % 3` -eq 0 ] || [ `expr $i % 5` -eq 0 ]) && [ `expr $i % 15` -ne 0 ]; then
        echo $i
    fi
done
```

#### Core Concepts Explored
* **Arithmetic Evaluation:** Uses the legacy command substitution wrapper `` `expr ...` `` to perform modulo arithmetic (`%`).
* **Boolean Logic:**
  * `||` represents logical OR.
  * `&&` represents logical AND.
* **Operator Precedence & Nesting:** Parentheses `( ... )` isolate the OR check before executing the AND verification.

---

### 6. 📝 String Character Counter: [`sample2.sh`](file:///C:/Bash_Scripting/sample2.sh)
Counts the frequency of a target character within a defined string using pattern matching.

#### Code Snippet
```bash
#!/bin/bash

x=mississipi
grep -o "s" <<< "$x" | wc -l
```

#### Core Concepts Explored
* **Here-String Redirection (`<<<`):** Passes the string value of a variable directly as standard input to the command.
* **Character Extraction (`grep -o`):** Matches only the specified target ("s") and prints each match on a new line.
* **Line Counting (`wc -l`):** Counts the lines output by grep, which corresponds to the occurrence frequency of the character.

---

### 7. 📁 Automation Directory Builder: [`second-shell.sh`](file:///C:/Bash_Scripting/second-shell.sh)
An automation script illustrating script-driven directory creation and file initialization.

#### Code Snippet
```bash
#!/bin/bash

# create a folder
mkdir arnab

# create a file
cd arnab
touch sample1 sample2
```

#### Core Concepts Explored
* **Directory Creation:** `mkdir <name>` creates a directory inside the current path.
* **Context Navigation:** `cd <name>` changes the execution environment path for subsequent commands.
* **Empty File Creation:** `touch` instantiates files if they do not exist, or updates their timestamps if they do.

---

## 📖 Command Reference Cheat-Sheet ([`commands.txt`](file:///C:/Bash_Scripting/commands.txt))

This repository maintains a catalog of standard terminal command definitions:

### File & System Manipulation
| Command | Primary Use Case | Example |
| :--- | :--- | :--- |
| `touch` | Create an empty file or modify timestamp. | `touch file.txt` |
| `ls -ltr` | List directory contents sorted by modification time (reverse). | `ls -ltr` |
| `cat` | Concatenate and display file content. | `cat file.txt` |
| `chmod` | Modify read/write/execute permissions. | `chmod +x script.sh` |
| `nano` | Simple terminal-based text editor. | `nano file.txt` |
| `mkdir` | Create a new subdirectory. | `mkdir new_dir` |
| `pwd` | Show full path of present working directory. | `pwd` |
| `rm -rf` | Recursively delete files and folders without prompting. | `rm -rf old_dir` |
| `wc -l` | Count the total number of lines in output/file. | `wc -l file.txt` |

### System Status & Process Inspection
| Command | Primary Use Case | Example |
| :--- | :--- | :--- |
| `df -h` | Display available and used disk space. | `df -h` |
| `top` / `htop` | Real-time monitoring of CPU/RAM resource usage. | `htop` |
| `free -g` | Check system memory details in Gigabytes. | `free -g` |
| `ps -ef` | Snapshot of all processes active on the machine. | `ps -ef` |
| `awk` | Text analysis and column processing engine. | `awk '{print $1}'` |
| `trap` | Intercept and handle signal interrupts (e.g., script exit). | `trap "echo exited" EXIT` |

### Network & Web Tools
| Command | Primary Use Case | Example |
| :--- | :--- | :--- |
| `curl` | Download page content or call APIs (outputs to stdout). | `curl https://api.ipify.org` |
| `wget` | Download and save files locally. | `wget http://example.com/file.zip` |
| `find / -name pam.d` | Find paths matching a name from root directory downwards. | `find / -name "pam.d"` |
| `nslookup` | Look up IP address records for domain names. | `nslookup google.com` |
| `dig` | Advanced DNS analysis tool for nameserver querying. | `dig google.com MX` |

---

## 🚀 How to Execute Scripts

To run any script in this repository, follow these standard steps:

1. **Grant Execution Permissions:**
   Before a script can be run, it must be marked as executable:
   ```bash
   chmod +x script_name.sh
   ```
2. **Execute the Script:**
   Run the script by referencing its location relative to the current directory:
   ```bash
   ./script_name.sh
   ```
