{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    userName = "soun1920";
    userEmail = "soun29300@gmail.com";

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAJ2rnT+2FqwL0Kvlc+mzYOcaH5jT5m0uMRxtYwp5pJn";
      signByDefault = true;
    };

    extraConfig = {
      gpg.format = "ssh";
      push.autoSetupRemote = true;
      credential."https://github.com" = {
        helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
      };
      credential."https://gist.github.com" = {
        helper = [
          ""
          "!${pkgs.gh}/bin/gh auth git-credential"
        ];
      };
    };
  };
}
