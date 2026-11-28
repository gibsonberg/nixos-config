# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

{
  #################################
  #                               #
  #  Central host configuration.  #
  #                               #
  #################################

  imports =
    [ # Include the results of the hardware scan.
      ../system # items shared across all hosts

      ./programs.nix
      ./users.nix

      ./hardware-configuration.nix
      ../../users/gibson/nixos-server.nix # can this be made user-agnostic
    ];

  # Boot #######################################################################

  # Networking #################################################################

  # Enable networking
  networking.networkmanager.enable = true;

  # Define hostname.
  networking.hostName = "central";

  # Required to fix tailscale exit node not having internet access.
  networking.firewall.checkReversePath = "loose";

  # Services ###################################################################
  services.tailscale.enable = true; # tailscale VPN
  # TODO: follow issue at https://github.com/nixos/nixpkgs/issues/438765
  #       comment out to test once resolved
  #       remove once tailscale builds successfully with check phase
  nixpkgs.overlays = [
    (self: super: {
      tailscale = super.tailscale.overrideAttrs (old: {
        # This prevents the `checkPhase` (the test suite) from running.
        doCheck = false;
      });
    })
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # SSH Configuration
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "gibson" ];
    };
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Nix environment ############################################################

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
