# 设置 Zsh 配置目录
export ZDOTDIR="$HOME/.config/zsh"

# Zim 安装目录
export ZIM_HOME="$ZDOTDIR/.zim"

# 跳过全局 compinit（由 zim 管理）
skip_global_compinit=1

# Fcitx5 输入法配置（Wayland 下只需要这两个）
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx

# Cargo
. "$HOME/.cargo/env"
