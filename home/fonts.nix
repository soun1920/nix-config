{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # nixpkgsで利用可能なフォント
    (nerdfonts.override { fonts = [ "HackGen" ]; })
    ibm-plex
  ];

  # nixpkgsにないフォント (PlemolJP NF, Moralerspace HWJPDOC) は
  # 現在 ~/.local/share/fonts/ にインストール済みのものをそのまま利用する。
  # 将来的には fetchzip derivation で管理する予定。

  fonts.fontconfig.enable = true;
}
