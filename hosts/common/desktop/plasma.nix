{ pkgs, ... }:
{

  services = {
    # Enable the KDE Plasma Desktop Environment.
    desktopManager.plasma6.enable = true;
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  environment = {
    systemPackages = with pkgs; [
      kdePackages.kate
      unrar
    ];
    # plasma6.excludePackages = with pkgs; [
    #  kdePackages.ark
    # ];
  };
}
