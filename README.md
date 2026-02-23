# dotfiles

这是一套仅包含配置文件的 dotfiles 仓库，不包含安装软件脚本。

## 目录结构

- `git/.gitconfig`
- `zsh/.zshrc`
- `tmux/.tmux.conf`
- `p10k/.p10k.zsh`

## 链接方式（手动软链接）

在任意 Unix 环境中，进入仓库后执行：

```bash
ln -snf "$PWD/git/.gitconfig" "$HOME/.gitconfig"
ln -snf "$PWD/zsh/.zshrc" "$HOME/.zshrc"
ln -snf "$PWD/tmux/.tmux.conf" "$HOME/.tmux.conf"
ln -snf "$PWD/p10k/.p10k.zsh" "$HOME/.p10k.zsh"
```

## 可选：本地机器私有覆盖

建议将机器特有配置放在以下文件（不纳入仓库）：

- `~/.zshrc.local`
- `~/.gitconfig.local`

示例：

```bash
cat > ~/.zshrc.local <<'CFG'
export EDITOR=nvim
alias ll='ls -lah'
CFG
```

```bash
cat > ~/.gitconfig.local <<'CFG'
[user]
	name = Your Name
	email = you@example.com
CFG
```
