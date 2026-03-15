$name = Read-Host "Git username"
$email = Read-Host "Git email"

git config --global user.name $name
git config --global user.email $email

git config --global core.autocrlf true

git config --global alias.lg "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all"

git config --global alias.s "status --short"
git config --global alias.sb "status -sb"