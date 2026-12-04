{ pkgs, lib, ... }:
{
  programs.bash = {
    enable = true;
    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#$(hostname)";
      rebuildalt = "sudo nixos-rebuild switch --flake /etc/nixos#$(hostname) --option build-dir /mnt/vmstorage/nix-build";
      home = "sudo -E nvim /etc/nixos/home.nix";
      config = "sudo -E nvim /etc/nixos/configuration.nix";
      nixd = "cd /etc/nixos";
      svim = "sudo -E nvim";
      extract = "tar -xf";
      bright = "sudo ddcutil setvcp 10 40 --display 2";
      dark = "sudo ddcutil setvcp 10 10 --display 2";
      windows = "nix-shell -p efibootmgr --run 'sudo efibootmgr --bootnext 0000 && sudo reboot'";
      nerdfetch = "/etc/nixos/modules/nerdfetch";
      fortnite = "sudo bootctl set-oneshot fortnite.conf &&
nix shell nixpkgs#efibootmgr -c sudo efibootmgr --bootnext 0007
";
    };
    bashrcExtra = ''
      /etc/nixos/modules/nerdfetch
    '';
  };
}
