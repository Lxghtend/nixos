{ extendModules, lib, pkgs, ... }:
let
  sources = import ./opensuse/sources.nix;
  signed = pkgs.callPackage ./opensuse/misc.nix { inherit sources; };
  kernel = pkgs.callPackage ./opensuse/kernel.nix {
    inherit sources;
    inherit (signed) opensuseCA;
    kernelPatches = [];
    kmps = [];
  };
  fortnite = (extendModules {
    modules = [{
      specialisation = lib.mkForce {};
      system.nixos.tags = [ "fortnite" ];
      boot.kernelPackages = lib.mkForce (pkgs.linuxPackagesFor kernel);
      boot.extraModulePackages = lib.mkForce [];
      boot.kernelPatches = lib.mkForce [];
      security.lsm = lib.mkForce [ "landlock" "lockdown" "yama" "integrity" "apparmor" "bpf" ];
      boot.kernelParams = [
        "lockdown=integrity"
        "iommu.passthrough=0"
        # EAC also expects this flag on this AMD host.
        "intel_iommu=on"
        "sysctl.kernel.kexec_load_disabled=1"
        "module.sig_enforce=1"
      ];
      boot.kernel.sysctl."kernel.kexec_load_disabled" = 1;
    }];
  }).config.system.build.toplevel;
in {
  # Build separately: do not register anything through the normal bootloader installer.
  system.build.fortnite = pkgs.runCommand "fortnite-boot-artifacts" {} ''
    mkdir -p "$out"
    ln -s ${fortnite} "$out/system"
    ln -s ${signed.opensuseSystemdBoot}/systemd-bootx64.efi "$out/systemd-bootx64.efi"
    ln -s ${signed.opensuseCA}/opensuse-ca.der "$out/opensuse-ca.der"
    cat > "$out/fortnite.conf" <<EOF
    title NixOS (Fortnite)
    sort-key nixos-fortnite
    linux /EFI/nixos-fortnite/bzImage.efi
    initrd /EFI/nixos-fortnite/initrd
    options init=${fortnite}/init $(cat ${fortnite}/kernel-params)
    EOF
  '';
}
