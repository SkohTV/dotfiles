{ pkgs, ... }:
{

  environment.systemPackages = (with pkgs; [
    neovim

    tree-sitter

    lua5_4_compat
    lua54Packages.luarocks
    lua-language-server

    pyright
    rust-analyzer
    nil
    zls

    bash-language-server
    shellcheck
    shfmt

    typescript-language-server
    rPackages.languageserver
    jdt-language-server
    cmake-language-server

    llvmPackages.openmp
    clang-tools
    vscode-langservers-extracted # for json, css & html
  ]);
}

