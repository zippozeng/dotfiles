if not set -q HOMEBREW_PREFIX
    if test -e /opt/homebrew/bin/brew
        /opt/homebrew/bin/brew shellenv | source
    else if test -e /usr/local/bin/brew
        /usr/local/bin/brew shellenv | source
    else
        return 1
    end

    # 镜像
    set -x HOMEBREW_API_DOMAIN "https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api" # 设置 Homebrew 的 API 域名
    set -x HOMEBREW_BOTTLE_DOMAIN "https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles" # 设置 Homebrew 的预编译二进制包的下载域名
    set -x HOMEBREW_BREW_GIT_REMOTE "https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/brew.git"
    set -x HOMEBREW_CORE_GIT_REMOTE "https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-core.git"
    set -x HOMEBREW_PIP_INDEX_URL "https://pypi.tuna.tsinghua.edu.cn/simple" # 设置 Homebrew 中使用的 Python 包管理器 pip 的索引 URL

    # brew command-not-found-init
    set HOMEBREW_COMMAND_NOT_FOUND_HANDLER (brew --repository)/Library/Homebrew/command-not-found/handler.fish

    if test -f $HOMEBREW_COMMAND_NOT_FOUND_HANDLER
        source $HOMEBREW_COMMAND_NOT_FOUND_HANDLER
    end

    # bison
    if test -e $(brew --prefix)/opt/bison/bin
        set -x PATH $(brew --prefix)/opt/bison/bin $PATH
    end

    # llvm
    if test -e $(brew --prefix)/opt/llvm/bin
        set -x PATH $(brew --prefix)/opt/llvm/bin $PATH
    end

    # rustup
    if test -e $(brew --prefix)/opt/rustup/bin
        set -x PATH $(brew --prefix)/opt/rustup/bin $PATH
    end
end