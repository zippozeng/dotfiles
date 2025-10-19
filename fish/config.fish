if status is-interactive
    # Commands to run in interactive sessions can go here
    # Set theme
    # fish_config theme choose "tokyonight_storm" > /dev/null
end

set fish_greeting

# repo
set -x REPO_URL "https://mirrors.tuna.tsinghua.edu.cn/git/git-repo"

# 设置Flutter镜像源和安装路径
set -x PUB_HOSTED_URL "https://pub.flutter-io.cn"
set -x FLUTTER_STORAGE_BASE_URL "https://mirrors.tuna.tsinghua.edu.cn/git/flutter" 
# set -x FLUTTER_HOME "/usr/local/share/flutter"

# 添加Flutter到PATH
# set -gx PATH $PATH $FLUTTER_HOME/bin
set -x DEPOT_TOOLS_UPDATE 0 # 禁止webrtc自动更新

# Rustup 清华镜像
set -x RUSTUP_UPDATE_ROOT https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup
set -x RUSTUP_DIST_SERVER https://mirrors.tuna.tsinghua.edu.cn/rustup

alias lazypodman='DOCKER_HOST=unix:///run/user/1000/podman/podman.sock lazydocker'

switch (uname)
    case Darwin
        # source (dirname (status --current-filename))/config-osx.fish
    case Linux
        # source (dirname (status --current-filename))/config-linux.fish
    case '*'
    #     source (dirname (status --current-filename))/config-windows.fish
end