{ config, pkgs, inputs, ... }:

{
  ################################
  #                              #
  # Gibson's NixOS Configuration #
  #                              #
  ################################

  # NOTE: should probably just have this be the baseline and then add the Steam install found in nixos.nix on top for graphical machines!
  programs = {
    # Enable fish and set as interactive shell.
    fish.enable = true;
    bash = {
      interactiveShellInit = ''
        if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
        fi
      '';
    };
  };
}
