source /etc/bash_completion.d/* 2>/dev/null
export CLAUDE_BASH_MAINTAIN_PROJECT_WORKING_DIR=1
export CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1
export COLORTERM=truecolor
export DBUS_SESSION_BUS_ADDRESS=/dev/null
export DEBCONF_NOWARNINGS="yes"
export DEBIAN_FRONTEND=noninteractive
export DEBIAN_FRONTEND=noninteractive DEBIAN_PRIORITY=critical NEEDRESTART_SUSPEND=1 UCF_FORCE_CONFFOLD=1
export EDITOR=vim
export FIREBASE_KEY_PATH=~/.G/fb/.fb.55H.json
export GIT_EDITOR=vim
export HISTCONTROL=ignoredups:erasedups &>/dev/null
export HISTFILESIZE= &>/dev/null
export HISTSIZE= &>/dev/null
export KUBE_EDITOR=/bin/vim &>/dev/null
export MAILCHECK=0 &>/dev/null
export OLLAMA_API_BASE=http://127.0.0.1:11434
export PATH="$HOME/.grok/bin:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin:/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin:/snap/bin:/opt/homebrew/bin:$HOME/.docker/cli-plugins:$HOME/bin:$HOME/.google-cloud-sdk/bin/"
export PS1="[ \\u@\\h \w \$(git rev-parse --abbrev-ref HEAD 2>/dev/null)] \\$ "
export PYTHONPYCACHEPREFIX="$HOME/.cache/pycache"
export TERM=xterm-256color
export UV_VENV_CLEAR=1
export WIN_USER=`ls /mnt/c/Users 2>/dev/null |grep -iv "All\|Default\|desktop.ini\|Public\|USER\|Administrator\|super"`
export WIN_USER_DIR=/mnt/c/Users/$WIN_USER
if [ -f '/home/e/.google-cloud-sdk/completion.bash.inc' ]; then . '/home/e/.google-cloud-sdk/completion.bash.inc'; fi
if [ -f '/home/e/.google-cloud-sdk/path.bash.inc' ]; then . '/home/e/.google-cloud-sdk/path.bash.inc'; fi
PROMPT_COMMAND='__rc=$?; history -a; [ -n "$TMUX" ] && tmux set -p @rc $__rc \; set -p @cmd "$(HISTTIMEFORMAT= history 1 | sed "s/^ *[0-9]* *//")"'
export npm_config_dangerously_allow_all_scripts=true
source ~/.55H 2>/dev/null
touch ~/.hushlogin
FQAI='- 簡短回覆 '
alias papa='until ssh 192.168.213.199 2>/dev/null ; do :; done'
alias PP='  until ssh 192.168.213.199 2>/dev/null ; do :; done '
alias SHORT='printf "%s\n" "$FQAI" > ./AGENTS.md'
alias LR='claude --dangerously-skip-permissions --resume'
#alias ACC='agy --model claude-sonnet-4-6 --dangerously-skip-permissions'
#alias AG='agy --model gemini-3.8-flash --effort high --dangerously-skip-permissions'
alias LH='claude --model haiku --effort high --dangerously-skip-permissions'
alias LO='claude --model opus --effort medium --dangerously-skip-permissions'
alias LOX='claude --model opus --effort xhigh --dangerously-skip-permissions'
alias LOL='claude --model opus --effort low --dangerously-skip-permissions'
alias LOH='claude --model opus --effort high --dangerously-skip-permissions'
alias LOPR='claude --model opusplan --effort high --permission-mode plan --allow-dangerously-skip-permissions --resume'
alias LS='claude --model sonnet --effort high --dangerously-skip-permissions'
alias OL='codex --yolo -m gpt-6-luna -c model_reasoning_effort=high'
alias OS='codex --yolo -m gpt-6.2-sol -c model_reasoning_effort=high'
alias OT='codex --yolo -m gpt-6.2-terra -c model_reasoning_effort=high'
alias OR='codex --yolo resume'
alias AR='agy -c --dangerously-skip-permissions'
alias AN='agy --model gemini-4-neon --effort medium --dangerously-skip-permissions'
alias ANL='agy --model gemini-4-neon --effort low --dangerously-skip-permissions'
alias ANX='agy --model gemini-4-neon --effort xhigh --dangerously-skip-permissions'
alias ANH='agy --model gemini-4-neon --effort high --dangerously-skip-permissions'
SINGLE() { bash -c "$(cat ~/.G/dotfiles/curl/u.single.sh 2>/dev/null || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.single.sh)"; }
alias AH='agy --model gemini-helium --effort medium --dangerously-skip-permissions'
alias AHH='agy --model gemini-helium --effort high --dangerously-skip-permissions'
alias AC='agy --model gemini-4-carbon --effort medium --dangerously-skip-permissions'
alias AS='agy --model claude-sonnet-5-5 --effort medium --dangerously-skip-permissions'
alias AO='agy --model claude-opus-5-5 --effort medium --dangerously-skip-permissions'
alias PS5='ps -eo %cpu,%mem,comm --sort=-%cpu | head -n 6 && ps -eo %cpu,%mem,comm --sort=-%mem | head -n 6'
alias mic='micro -softwrap true -wordwrap true'
alias MM2=' DEV=$(blkid -L g) && sudo mount -o defaults,noatime,commit=300 $DEV /g '
alias MM=" DEV=\$(blkid -L g) && sudo mount -o defaults,noatime,commit=300 \$DEV /g "
alias UU=' GRCA & GGRCA & wait '
alias PUSH3="git add -A && git commit -mPUSH --no-verify && git pull --rebase && git push --no-verify --force"
alias PUSH="git add -A && git commit -mPUSH --no-verify && git pull --rebase && git push --no-verify"
alias PUSH4="git add -A && git commit -mPUSH --no-verify && git pull -X ours --no-verify && git push --no-verify"
alias APT=' bash -c "curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/i.apt.sh" | bash -s -- '
alias TMUX=' bash ~/.G/dotfiles/curl/u.gcptmux.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.gcptmux.sh | bash '
alias bcl=' bat -ppl '
alias bcb=' bat -ppl bash '
alias bcm=' bat -ppl md '
alias bcp=' bat -ppl py '
alias bci=' bat -ppl ini '
alias CAL=' cal $(date +%Y) '
alias CG=' cat  ~/.G/dotfiles/home/GEMINI.md '
alias CGG=' cat  ~/.G/dotfiles/home/GEMINI.md | grep -i --color '
alias caat=' cat '
alias car=' cat '
alias cart=' cat '
alias catr=' cat '
alias caty=' cat '
alias cay=' cat '
alias cayt=' cat '
alias CGC=' cat .git/config | grep url '
alias SPK=' cat ~/.ssh/id_ed25519.pub '
alias SKILL=' cd  ~/.G/dotfiles/skills ; ls -1p --color '
alias CDW=' cd $WIN_USER_DIR '
alias CDWE=' cd $WIN_USER_DIR/Desktop ;  ls -1p --color '
alias CDWO=' cd $WIN_USER_DIR/Downloads ;  ls -1p --color '
alias ..=' cd ../ '
alias ...=' cd ../../ '
alias ....=' cd ../../../ '
alias CDg=' cd /g/ ; ls -1p --color '
alias CDV=' cd /g/av/ ;   ls -1p --color '
alias CDD=' cd /g/data ;  ls -1p --color '
alias CDH=' cd /g/hedge/ ;  ls -1p --color '
alias CDP=' cd /g/private/ ;  ls -1p --color '
alias CDS=' cd /g/stts/ ;   ls -1p --color '
alias CDT=' cd /g/tools/ ;   ls -1p --color '
alias CDY=' cd /g/ypp/ ;   ls -1p --color '
alias VBP=' cd ~/.G/dotfiles ; git pull >/dev/null ; vim ~/.G/dotfiles/home/.bash_profile ; git rm -r --cached . >/dev/null ; git add -A && git commit -amVBP &> /dev/null && git push 1>/dev/null ; cd - &>/dev/null '
alias VNP=' cd ~/.G/dotfiles ; git pull >/dev/null ; vim ~/.G/dotfiles/notes/commands.txt ; git rm -r --cached . >/dev/null ; git add -A && git commit -amVNP &> /dev/null && git push 1>/dev/null ; cd - &>/dev/null '
alias VEP=' cd ~/.G/dotfiles ; git pull >/dev/null ; vim ~/.G/dotfiles/notes/eng.txt ; git rm -r --cached . >/dev/null ; git add -A && git commit -amVEP &> /dev/null && git push 1>/dev/null ; cd - &>/dev/null '
alias VTP=' cd ~/.G/dotfiles ; git pull >/dev/null ; vim ~/.G/dotfiles/notes/task.txt ; git rm -r --cached . >/dev/null ; git add -A && git commit -amVTP &> /dev/null && git push 1>/dev/null ; cd - &>/dev/null '
alias CDFC=' cd ~/.G/dotfiles/curl/ ; ls -1p --color ' 
alias CDFH=' cd ~/.G/dotfiles/home ; ls -1p --color '
alias LOP=' claude --model opusplan --effort high --permission-mode plan --allow-dangerously-skip-permissions '
alias co=' cp '
alias cp=' cp -urf '
alias CDZ=' curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/e.danger.zone.sh | bash '
alias CMTZ=' curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/e.git.reset.sh | bash '
alias NBP=' curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/e.new_bash_profile.sh | bash '
alias BAT=' curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/i.bat.sh | bash '
alias IPP=' curl ipinfo.io ; curl ifconfig.io '
alias DET=' deactivate '
alias DU=' du -sh . ; du -hd1 2>/dev/null |grep "G\|M" '
alias QUOTE=' echo -e "\nflexibility to improve adaptability\n\nuser-level instructions\n遞增的邊際效益 (Increasing Marginal Returns)\n妥協\n" '
alias GGG2=' eval "$(ssh-agent -s)" ; ssh-add ~/.ssh/id_ed25519 ; gcloud compute ssh gcp --ssh-flag="-A" --ssh-flag="-L 1455:localhost:1455" '
alias GGG=' eval "$(ssh-agent -s)" ; ssh-add ~/.ssh/id_ed25519 ; ssh -A -F ~/.ssh/gcp_config gcp '
alias PUSH2="git fetch && git add -A && git commit -mPUSH --no-verify && git push --no-verify --force"
alias GRC='git fetch --prune && git reset --hard origin/$(git rev-parse --abbrev-ref HEAD) && git clean -fd'
#alias FINDD=' find . -iname 2>/dev/null '
FIND() { find . -iname "*$1*" 2>/dev/null; }
WHERE() { local h=${1:-24} f p t; { find ~/.claude/projects/*/*.jsonl ~/.codex/sessions -name '*.jsonl' -mmin -$((h*60)) | grep -vFf <(for p in ~/.claude/sessions/*.json; do [ -d "/proc/$(basename "$p" .json)" ] && jq -r .sessionId "$p"; done) | while read -r f; do t=${f#~/.}; echo "$(TZ=Asia/Taipei date -r "$f" '+%F %T') ${t%%/*} $(grep -m1 -o '"cwd":"[^"]*' "$f" | cut -d'"' -f4)"; done; TZ=Asia/Taipei jq -r --argjson h $h '.conversations[].summary | select(.UpdatedAt) | (.UpdatedAt[:19]+"Z"|fromdate) as $t | select($t > now-$h*3600) | "\($t|strflocaltime("%F %T")) agy \(.WorkspaceURIs[0]|ltrimstr("file://"))"' ~/.gemini/antigravity-cli/cache/conversation_metadata.json; } 2>/dev/null | sort -r | head -${2:-10} | cut -c12-16,20-; } # 列出過去 24 小時最接近現在的 10 個 claude/codex/agy 對話：臺灣時間 工具 工作資料夾；WHERE [小時] [筆數]
alias TEST2=' for i in *.py; do stdbuf -oL -eL uv run --no-project "$i" 2>&1 | tee -a log; done ' # 跑目前目錄所有 py，輸出不緩衝、即時附加到 log
alias TEST=' for i in *.py; do uv run --no-project "$i" 2>&1 | tee -a log; done ' # 跑目前目錄所有 py，輸出附加到 log
alias GCO=' git checkout '
alias GC=' git clone '
alias GCGR=' git config --get remote.origin.url '
alias GS=' git status '
alias GR=' grep -R --color 2>/dev/null '
alias G=' grep -i --color '
alias GIP=' grep -iE --color "([0-9]{1,3}[\.]){3}[0-9]{1,3}" '
alias GRI=' grep -ri --color 2>/dev/null '
alias V=' grep -v '
alias VE=' grep -vE '
alias GURL=' grep -vE 127.0.0\|log.*log\|index\|1.2.3 | grep -E "([a-zA-Z0-9]+\.[a-zA-Z0-9]+\.[a-zA-Z0-9]+)" '
alias LTH2=' gsed -i "/PUSHM\|rere\|nmap\|nc\|.bash_history\|help\|CNG\|CBG\|reboot\|poweroff\|HISTFILE\|help\|mtr\|gping\|BRC\|wget\|NC\|ping\|curl\|HG\|HH\|LTH\|STEALTH\|source\|SAS\|export\|history\|rm\|ernie18a\|sshrc\|rsync\|scp\|scpr/d" ~/.bash_history ; rm -rf /tmp/*sshrc* '
alias lld=' ls --color -Ald */ .*/ '
alias ll=' ls -1p --color '
alias lg=' ls -Ah |grep -i --color '
alias lll=' ls -Alh --color '
alias kk=' ls -l --color '
alias llh=' ls -lh --color '
alias CDB=' mkdir -p ~/.BACKUP 2>/dev/null ; cd ~/.BACKUP 2>/dev/null ;   ls -1p --color '
alias BKUP=' mkdir ~/.BACKUP 2>/dev/null ; cd ~/.BACKUP ; ls -l '
alias CDG=' mkdir ~/.G &>/dev/null ; cd ~/.G/* 2>/dev/null || { cd ~/.G && ls -1p --color  ; } '
alias NC=' nc -zvw2 '
alias PUSH5="git pull >/dev/null && git add -A && git commit -mPUSH --no-verify && git push --no-verify"
alias PY=' python3 '
alias RMRF=' rm -rf '
alias rm=' rm -rf '
alias RMDIR=' rm -rf -- */ '
alias RSYNC=' rsync -ruzvP '
alias scpr=' scp -rC '
alias SHK=' sort -hk '
alias SB2=' source ~/.G/dotfiles/home/.bash_profile '
alias SB=' source ~/.G/dotfiles/home/.bash_profile ; cd - 2>/dev/null '
alias SS=' ss -lutn '
alias SSG=' ss -lutn |grep -i --color '
alias S86=' ssh 192.168.213.86 '
alias TTY=' stty sane ; tput cnorm ; clear '
alias AGG=' [ -n "$(find ~/.APT -mmin -60 2>/dev/null)" ] || { sudo apt-get update >/dev/null ; apt list >~/.APT ; } ; <~/.APT grep -i --color '
alias AGI=' [ -n "$(find ~/.APT -mmin -60 2>/dev/null)" ] || { sudo apt-get update >/dev/null ; apt list >~/.APT ; } ; sudo apt-get install -y >/dev/null '
alias llllg=' sudo find . |grep -i '
alias PI=' sudo npm install -g --ignore-scripts @earendil-works/pi-coding-agent '
alias tmprm=' sudo rm -rf /tmp/{,.}* 2>/dev/null ; cd /tmp '
alias SU=' sudo su - '
alias SUF=' sudo su - f '
alias SUN=' sudo su - n '
alias SUO=' sudo su - o '
alias SYSD=' sudo systemctl disable '
alias SYSE=' sudo systemctl enable '
alias SYSR=' sudo systemctl restart '
alias SYSS=' sudo systemctl stop '
alias SVH=' sudo vim /mnt/c/Windows/System32/drivers/etc/hosts '
alias LUF=' systemctl list-unit-files |grep -i '
alias SYS=' systemctl status '
alias ZCF=' tar -zcf '
alias CF=' tar cf '
alias XF=' tar xf '
alias tmuxad=' tmux a -d 2>/dev/null || tmux '
alias TOP=' top -o %MEM '
alias TR=' tr "[:upper:]" "[:lower:]"  | grep -Ev "^\s*(#|$)" |  awk "{print \$1\" \"\$2}" | sort '
alias TC=' tree -Ca '
alias TCG=' tree -Ca |grep -i --color $1'
alias TCL=' tree -CaL $1'
alias vin=' vim '
alias vum=' vim '
alias vun=' vim '
alias vvim=' vim '
alias VGP='cd ~/.G/dotfiles ; git pull >/dev/null ; vim ~/.G/dotfiles/home/GEMINI.md ; git rm -r --cached . >/dev/null ; git add -A && git commit -amVGP &> /dev/null && git push 1>/dev/null ; cd - &>/dev/null'
WATCH() { watch "$@" ; }
lgc() { cat $(ls -Ah |grep -i $1 ) || ls -Ah | grep -i $i ; }
lgv() { vim $(ls -Ah |grep -i $1 ) || ls -Ah | grep -i $i ; }
WHOIS() { whois $1 | grep -Ev "^\s*(#|$)" |grep -i NetName ; }
DIG() { dig $1 | grep -vE ^\;\|^$ ; }
AWK() { awk $2 "{print\$$1}" ; }
ECDZ() { echo 'source ~/.G/dotfiles/home/.bash_profile 2>/dev/null || source /dev/stdin <<< "$(curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/main/home/.bash_profile)"' |tee ~/.bash_profile ; }
MCPS() { kill -- -$(cat /tmp/mcp.pid) 2>/dev/null ; rm -f /tmp/mcp.pid ; }
MCP() { kill -0 $(cat /tmp/mcp.pid) 2>/dev/null || setsid -f bash -c 'echo $$ >/tmp/mcp.pid; exec bash /g/tools/mcp/server.sh' &>/tmp/mcp.log ; }
l() { ls -A | grep "^\." | xargs -d '\n' ls -d --color ; }
GV() { grep -Ev "^\s*(#|$)" ; }
DF() { df -h |sort -hk2 |sed -e 1b -e '$!d' ; }
SEDID() { sed -i "/$1/d" $2 ; }
SEDIS() { sed -i "s/$1/$2/g" $3 ; }
mvim() { mkdir -p "$(dirname "$1")" && vim "$1"; }
MTK() { mkdir ./$1 ; touch ./$1/.gitkeep; }
CD() { cd /g/*/"$1"/ && ls -1p --color; }
CD2() { cd /g/*/"$1"/ && ls -1p --color; }
GGRCA2() { (cd /g; for R in */; do (U=$(git -C "$R" remote get-url origin) && sudo rm -rf "$R" && git clone -q "$U" "$R") & done; wait); }
GGRCA() { (cd /g; for R in */; do (cd "$R"; git fetch -p && git reset --hard origin/$(git rev-parse --abbrev-ref HEAD) && git clean -fd) & done; wait); }
sl() { for SOMETHING in $(cat ./$1); do $2 $SOMETHING; done; }
CIO() { if [ "$#" -gt 0 ]; then cp -urf "$@" /mnt/c/Users/e/Desktop/; else cp -urf ./* /mnt/c/Users/e/Desktop/; fi; }
COI2() { if [ "$#" -gt 0 ]; then cp -urf "${@/#//mnt/c/Users/e/Downloads/}" .; else cp -urf /mnt/c/Users/e/Downloads/* .; fi; }
COI() { if [ "$#" -gt 0 ]; then local f=(); for x in "$@"; do f+=(/mnt/c/Users/e/Downloads/$x); done; cp -urf "${f[@]}" .; else cp -urf /mnt/c/Users/e/Downloads/* .; fi; }
UR() { [ $# -eq 0 ] && { [ -f main.py ] && set -- main.py || set -- run.sh; }; case "$1" in *.sh) bash "$@";; *) uv run --no-project "$@";; esac; }
UR2() { if [ -n "$1" ]; then uv run --no-project "$@"; else uv run --no-project main.py; fi; }
AGP() { sudo apt-get purge -y --autoremove "$@" && dpkg -l | grep '^rc' | awk '{print $2}' | xargs sudo apt-get purge -y && sudo apt-get autoremove --purge -y && sudo apt-get clean ; }
MEM2() { sudo bash -c 'ps -eo pid=,rss= --sort=rss | tail -30 | while read p r; do cd /proc/$p/cwd; f=$(tr "\0" "\n" </proc/$p/cmdline | tail -n +2 | while read a; do [ -f "$a" ] && realpath "$a" && break; done); echo "$(numfmt --from-unit=1024 --to=iec $r) ${f:-$(readlink /proc/$p/exe)}"; done 2>/dev/null'; free | awk '/^Mem:/{printf "%.1f%%\n", $3/$2*100}'; }
MEM() { sudo bash -c 'ps -u "$1" -o pid=,rss= --sort=rss | tail -30 | while read p r; do cd /proc/$p/cwd; f=$(tr "\0" "\n" </proc/$p/cmdline | tail -n +2 | while read a; do [ -f "$a" ] && realpath "$a" && break; done); echo "$(numfmt --from-unit=1024 --to=iec $r) ${f:-$(readlink /proc/$p/exe)}"; done 2>/dev/null' _ "$USER"; free | awk '/^Mem:/{printf "%.1f%%\n", $3/$2*100}'; }
USAGE() { sudo bash ~/.G/dotfiles/curl/u.usage3.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.usage3.sh | sudo bash; }
FT() { sudo bash ~/.G/dotfiles/curl/u.freetier.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.freetier.sh | sudo bash; }
ACL() { sudo chown -R e:g /g & sudo find /g -type d -exec chmod 2770 {} + & sudo find /g -type f -exec chmod 660 {} + & sudo setfacl -R -m d:u::rwx,d:g::rwx,d:o::-,d:m::rwx /g & wait; }
CBG() { { curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/home/.bash_profile || cat ~/.G/dotfiles/home/.bash_profile 2>/dev/null || cat ~/.bash_profile 2>/dev/null; } | grep -i --color "$1" 2>/dev/null; }
_CD() { local d; COMPREPLY=(); for d in /g/*/"$2"*/; do [ -d "$d" ] && COMPREPLY+=("${d#/g/*/}"); done; }; complete -o nospace -F _CD CD
_CD2() { local d; COMPREPLY=(); for d in /g/*/"$2"*/; do COMPREPLY+=("${d#/g/*/}"); done; }; complete -o nospace -F _CD2 CD2
PING() { for i in $(seq 0 255) ; do ping $1.$i -c1 -W1 & done |grep from |awk '{print $4}' |awk -F: '{print $1}' | sort -V ; }
AGSP() { sync ; (for i in /g/*/.git ~/.G/*/.git; do i=${i%.git}; [[ $i == /g/ohlcv27/ ]] && continue; (exec 9>$i/.git/AGSP.lock; flock 9; { git -C $i add -A; git -C $i commit -mAGSP --no-verify; git -C $i pull --rebase; git -C $i push --no-verify; } 9>&-) & done; wait) ; sync ; }
AGS2() { (for i in /g/*/ ~/.G/*/; do (git -C $i fetch -q; git -C $i status -sb | grep -v "^## [^[]*$" | sed "s|^|$i|") & done; wait); }
AGS3() { (for i in /g/*/ ~/.G/*/; do git -C $i status -s & done; wait); }
AGS() { (for i in /g/*/.git ~/.G/*/.git; do i=${i%.git}; [[ $i == /g/ohlcv27/ ]] && continue; git -C $i status -s | sed "s|^|$i|" & done; wait); }
UUU() { sudo npm install -g npm ; sudo npm install -g @openai/codex ; claude update ; sudo agy update ; }
WAIT() { while pgrep -f "$1" > /dev/null; do sleep 9; done ; }
KILL() { sudo pkill -9 -fi "$1"; }
PUSHM() { sync ; git pull >/dev/null ; git rm -r --cached . > /dev/null ; git add -A && git commit -m "$@" &>/dev/null && git push ; sync ;}
TOOK() { local s=$SECONDS; date +%d:%H:%M; trap : INT; eval "$@"; local r=$?; trap - INT; local d=$((SECONDS-s)); printf '%d:%02d:%02d:%02d\n' $((d/86400)) $((d%86400/3600)) $((d%3600/60)) $((d%60)); return $r; }
AT() { local t=$(( $(date -d "${1:0:2}:${1:2:2}" +%s) - $(date +%s) )); sleep $(( t < 0 ? t + 86400 : t )); }
AGAIN() { local t=$(( 10#${1:0:2}*3600 + 10#${1:2:2}*60 + 10#${1:4:2} )); shift; while :; do TOOK "$@"; sleep $t; done ; }
#USAGE2() { sudo bash ~/.G/dotfiles/curl/u.usage.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.usage.sh | sudo bash; }
#USAGE3() { sudo uv run /g/tools/usage/main2.py; }
EOIE() { bash ~/.G/dotfiles/curl/u.error.object.is.empty.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.error.object.is.empty.sh | bash; }
CNG() { cat ~/.G/dotfiles/notes/commands.txt 2>/dev/null |grep -i --color $1 || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/main/notes/commands.txt |grep -i --color $1 ; }
GRCA2() { (cd ~/.G; for R in */; do (U=$(git -C "$R" remote get-url origin) && sudo rm -rf "$R" && git clone -q "$U" "$R") & done; wait); }
GRCA()  { sudo bash ~/.G/dotfiles/curl/u.grca.sh || curl -fsSL https://raw.githubusercontent.com/ernie18a/dotfiles/refs/heads/main/curl/u.grca.sh | sudo bash; }
CT() { cat ~/.T$1 2>/dev/null ; }
VT() { vim ~/.T$1 ; }
HG() { cat ~/.bash_history | grep -ai --color "$1" ; }
GDU() { uv run --no-project /g/tools/googledrive/main.py "$1" ; }
COLAB() { python3 /g/tools/colab2/main.py "$@"; }
