#!/usr/bin/env bash

alias killnode='cmd.exe /c "taskkill /F /IM node.exe"'

# J
alias j='~/j/J9.6/bin/jconsole.exe'
jx() { echo "echo ($1)" | j; }
# jx-rev2() { echo "echo ($1) 'REVELATOR'" | j; }
jx-rev() { echo "echo (($1) 'REVELATOR')" | j; }

# shortcuts to quickly edit configuration files
alias .edit-bashrc="vim ${D_HOME}/.bashrc"
alias .edit-bash-index="vim ${D_DEFS}/index.sh"
alias .edit-bash-aliases="vim ${D_DEFS}/def-aliases.sh"
alias .edit-bash-envars="vim ${D_DEFS}/def-envars.sh"
alias .edit-bash-private="vim ${D_DEFS}/def-private.sh"

alias .edit-gitconfig="vim ${D_HOME}/.gitconfig"
alias .edit-gitignore="vim ${D_HOME}/.global.gitignore"
alias .edit-vimrc="vim ${D_HOME}/.vimrc"
alias .edit-hosts="sudoedit /c/WINDOWS/System32/drivers/etc/hosts"
# alias .edit-hosts="code /c/WINDOWS/System32/drivers/etc/hosts"

# general
alias _="sudo"
alias sagi="sudo apt-get install"
alias .relog=". ${D_HOME}/.bashrc"

# alias thisdir='echo $(dirname "$(readlink -f "${BASH_SOURCE[0]}")")'

alias ..="cd .."
alias ...="cd ../.."

alias lsd="ls -aghpr --group-directories-first"
alias lst="ls -aghpt"
alias ..l="cd ..; ls -agGhp"

alias tailf="clear && tail -fn +1"
alias tailw="clear && tail -fn +1 \"$(ls -t | head -n1)\""

# more git macros defined in ${D_HOME}/.gitconfig
alias .g="git"
alias g="git"
alias gi="git"
alias gt="git"
alias it="git"

alias isup="ping 8.8.8.8"

# navigation shortcuts
alias .cd-="cd - > /dev/null"
alias .cg="cd !$:t:r" # e.g. `git clone ...repo.git && .cg
alias .open="start ."

# dotfile tools
alias .cd.="cd ${D_DOT}"
alias .cd-defs="cd ${D_DEFS}"
alias .cd-ahk="cd ${D_AHK}"
alias .cd-vs="cd ${D_VS}"
# alias .cd-snippets="cd ${D_VS_SNIPPETS}"

alias .open.="start ${D_DOT}"
alias .open-defs="start ${D_DEFS}"
alias .open-ahk="start ${D_AHK}"
alias .open-vs="start ${D_VS}"

alias .code.="code ${D_DOT}/.vscode/dot.code-workspace"
alias .code-defs="code ${D_DEFS}"
alias .code-ahk="code ${D_AHK}/.vscode/ahk.code-workspace"
alias .code-vs="code ${D_VS}"
# alias .code-snippets="code ${D_VS}/snippets-meta/snippets.code-workspace"
alias .code-visx="code ${D_GIT}/visx"

alias .code-akasha="code ${AKASHA}"
alias .code-aseprite="code ${AK_ASEPRITE}"

alias .cd-revelator="cd ${D_REVELATOR}"
alias .open-revelator="start ${D_REVELATOR}"
alias .code-revelator="code ${D_REVELATOR}/.vscode/REVELATOR.code-workspace"
alias .godot-revelator="start ${D_REVELATOR}/project.godot"
alias .revelator=".cd-revelator && .code-revelator && .godot-revelator"

alias godot="${D_HOME}/godot/Godot_v4.6.3-stable_mono_win64/Godot_v4.6.3-stable_mono_win64.exe"
alias meow="godot --headless -s ./cards/run_me.gd"

alias .cd-aletheia="cd ${D_ALETHEIA}"
alias .open-aletheia="start ${D_ALETHEIA}"
alias .code-aletheia="code ${D_ALETHEIA}/.vscode/aletheia.code-workspace"
alias .aletheia=".cd-aletheia && .code-aletheia"

alias .cdk="cd ${D_K}"

.code() {
  code "$(ls ./.vscode/*.code-workspace | head -1)"
}

alias .dc="git dcode"

# alias .cp~="cp -r ~/.{bash{-defs,_profile,rc},conemu,git{config,ignore-global},sharpkeys,vimrc} ${D_SOURCE}"
# alias .cp-vs="cp -r ${D_VS}/{css,snippets,{keybindings,settings}.json} ${D_SOURCE}/.vs"

alias .ssh-start="eval \"$(ssh-agent -s)\""
# alias .ssh-example=".ssh-start && ssh-add ${SSH}/example"
# alias .ssh-github=".ssh-start && ssh-add ${D_SSH}/github"

# TODO: move to private

alias .start-ahk=".run-if-exists ${D_AHK}/run.sh"
alias .kill-ahk="WMIC PROCESS where \"Name='AutoHotkey.exe'\" CALL Terminate"
alias .cycle-ahk=".kill-ahk; .start-ahk" # correct connective? quiet?

alias .kill-java="WMIC PROCESS where \"Name like 'java%'\" CALL Terminate"
alias .kill-gradle="WMIC PROCESS where \"Name like 'java%' AND CommandLine like '%GradleDaemon%'\" CALL Terminate"

# PGP
alias .decrypt-clipboard="cat ${CLIP} | gpg --decrypt"
alias .decrypt="cat ${CLIP} | gpg --decrypt > ${CLIP}"

# Akasha
alias @K="cd ${AKASHA}"
alias .treemap-akasha="~/WinDirStat/WinDirStat.exe \"0|C:\Users\clarity\obsidian\akasha\""

alias .cd-foolproof="cd ${FOOLPROOF}"
alias .code-foolproof="code ${FOOLPROOF}/.vscode/FOOLPROOF.code-workspace"
alias .obs-foolproof="start obsidian://open?vault=FOOLPROOF"
alias .foolproof=".cd-foolproof && .code-foolproof && .obs-foolproof"
alias .fp="yarn --cwd ${FOOLPROOF}/generator"

# JS tools
alias ts-node="npx ts-node"
alias .rm-node-modules="npx remove-node-modules"
alias .rm-node-cache="rm -rf ./node_modules/.cache"

# NPM tools
alias npm-list-global="npm list g --depth 0"
alias yarn-link-list="ls -la node_modules | grep ^l"

# AHK tools
.run-ahk() {
  . ${D_AHK}/run.sh
}

alias .set=".set-ticket"
.set-ticket() {
  local regex='^[0-9]+$'
  if [[ ! $1 =~ $regex ]]; then
    echo "ERROR: Invalid ticket number" >&2
    return
  fi

  sed -i "s/\(^ *FeatureTicket := \)[[:digit:]]\+$/\1$1/" ${D_AHK}/scripts/private/ticket-interpolation.ahk
  .run-ahk
}

alias .set-yall=".set-yall-ticket"
.set-yall-ticket() {
  local regex='^[0-9]+$'
  if [[ ! $1 =~ $regex ]]; then
    echo "ERROR: Invalid ticket number" >&2
    return
  fi

  sed -i "s/\(^ *IntegrationTicket := \)[[:digit:]]\+$/\1$1/" ${D_AHK}/scripts/private/ticket-interpolation.ahk
  .run-ahk
}

# Unused / unsorted
# alias python2="winpty /c/Python27/python.exe"
# alias py2=python2
# alias py3=python3
# alias protocol="code ${D_GIT}/protocol_1/protocol.txt"
alias .net="dotnet"
# alias .tg=".net run --"
# alias .code-tg="code ${AKASHA}/revelator/Tropogram/.vscode/tropogram.code-workspace"

# quickWit's YESTERDAVIARY
alias .code-qwk="code ~/.openclaw"
alias qwk-roost="openclaw"
alias qwk="openclaw gateway"
alias qwk-stop="qwk stop"
alias qwk-start="qwk start"
alias qwk-restart="qwk restart"
alias qwk-cycle="qwk-stop && qwk-start"
alias qwk-dash="qwk-roost dashboard"
alias qwk-deploy="qwk-cycle && qwk-roost dashboard"
