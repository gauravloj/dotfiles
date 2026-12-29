# Useful alias
alias selia='alias | grep '
alias ggpullr='git pull --rebase origin main'
alias rmrf='rm -rf'
alias h='history'
alias hs='history | grep'
alias hsi='history | grep -i'
alias hsbuilt='builtin history'
alias n="nvim"
alias top="top -stats pid,command,cpu,mem,ports,threads,username -n20"
alias mansearch="man -K"
alias say="say -v  Veena"
alias wifi="networksetup -setairportpower en0"
alias findwifipass="sudo security find-generic-password -ga"
alias python="python3"
alias ls-service="lsof -iTCP -sTCP:LISTEN -P -n"

# Remove apple quarantine attribute from new installer
# xattr -d -r com.apple.quarantine .

# -P acts like shred
# alias rm='rm -P'
# alias sshvisual='ssh -T git@github.com -o VisualHostKey=yes'
# alias addagent='eval $(ssh-agent -s) && ssh-add ~/.ssh/id_rsa'

# https://unix.stackexchange.com/questions/22615/how-can-i-get-my-external-ip-address-in-a-shell-script
# alias wanipcrl='curl eth0.me'
# alias wanip='dig @resolver4.opendns.com myip.opendns.com +short' 
# alias wanip4='dig @resolver4.opendns.com myip.opendns.com +short -4'
# alias wanip6='dig @resolver1.ipv6-sandbox.opendns.com AAAA myip.opendns.com +short -6'



# helpful coding aliases
alias ghlatestbuildstatus="gh run list -L 1 | cut -f7 | xargs -n 1 gh run watch"
alias ghprnew="gh pr create --fill"  # create new pr from curr branch to main branch
alias ghprsquash="gh pr merge --squash" # merge active pull request for current branch


# alias homeaddr='echo "home address" | pbcopy'
alias checkvancc="curl https://fanexpohq.com/fanexpovancouver/volunteer/ 2>&1 | grep -o 'Volunteer applications will be available in soon'"
alias ping="ping -c 5"

# set nvim command inside its terminal buffer
if [ -n "$NVIM" ]; then
  if [ -x "$(command -v nvr)" ]; then
   alias nvim=nvr
  else
    alias nvim='echo "No nesting!"' fi
  fi
fi
