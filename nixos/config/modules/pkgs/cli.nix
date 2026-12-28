{ pkgs, ... }:
{
  programs = {
    nh.enable = true;
    ssh.startAgent = true;
  };

  environment.systemPackages = (with pkgs; [
    ### Man pages
    man-pages
    man-pages-posix

    ### Files
    zip
    unzip

    ### Core
    wget # download file
    file # file information
    bluez # bluetooth daemon
    bluetuith # bluetooth tui
    networkmanager # wifi connection
    steam-run # for fhs required apps
    imagemagick # for image manipulation
    ffmpeg # for video manipulation

    ### Advanced
    perf # for bpfilter
    starship
    hyperfine
    fzf
    jq
    gh
    awscli2

    ### Improved
    eza # ls
    bat # cat
    ripgrep # grep
    zoxide # cd

    ### Terminal User Interface
    btop # ressource monitor
    zellij # terminal multiplexer
    lazygit # git interface
    mprocs # long running process manager
    opencode # llm agent tui
    claude-code # as a backend for opencode lmao

    ### Utils
    pkg-config # for cmake
    openssl # ssl
    openssh # ssh

    home-manager
  ]);
}
