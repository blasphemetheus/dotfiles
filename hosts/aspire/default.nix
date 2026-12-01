# aspire — the laptop (Acer Aspire Go 15 AG15-21PT: Ryzen 5 7520U, Radeon 610M
# iGPU, 16 GB). Shared system config lives in ../../configuration.nix; this
# file only adds what a battery-powered, integrated-graphics machine needs.
# No NVIDIA, no OpenRGB, no monitor-link heal units — the scripts that drive
# those all no-op when the hardware is absent. ollama does run here, CPU-only
# with one small model for pooter (../../profiles/laptop.nix).
{ config, pkgs, inputs, ... }:

let
  kernel = config.boot.kernelPackages.kernel;

  # The internal mic is a digital mic on the AMD audio coprocessor, not on
  # the Realtek codec. Its machine driver (snd-soc-acp6x-mach) only binds on
  # boards in its DMI quirk table, and this one (board "Herbag2_MDU") isn't
  # there — upstream only has "Herbag_MDU". Rebuild just that module with
  # the board added; depmod prefers updates/ over the stock copy. Drop this
  # once upstream lists the board.
  acp6xMachAspire = pkgs.stdenv.mkDerivation {
    pname = "snd-soc-acp6x-mach-aspire";
    inherit (kernel) version src;
    nativeBuildInputs = kernel.moduleBuildDependencies;

    unpackPhase = ''
      tar -xf $src --wildcards --strip-components=5 \
        '*/sound/soc/amd/yc/*'
      echo 'obj-m := snd-soc-acp6x-mach.o' > Kbuild  # replaces the dir's own Makefile
      echo 'snd-soc-acp6x-mach-y := acp6x-mach.o' >> Kbuild
    '';

    postPatch = ''
      substituteInPlace acp6x-mach.c --replace-fail \
        'yc_acp_quirk_table[] = {' \
        'yc_acp_quirk_table[] = {
      {
        .driver_data = &acp6x_card,
        .matches = {
          DMI_MATCH(DMI_BOARD_VENDOR, "MDC"),
          DMI_MATCH(DMI_BOARD_NAME, "Herbag2_MDU"),
        }
      },'
    '';

    buildPhase = ''
      make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
        M=$PWD modules
    '';

    installPhase = ''
      install -Dm444 snd-soc-acp6x-mach.ko \
        $out/lib/modules/${kernel.modDirVersion}/updates/snd-soc-acp6x-mach.ko
    '';
  };
in
{
  imports = [
    ./hardware-configuration.nix
    ../../configuration.nix
    ../../profiles/laptop.nix
  ];

  networking.hostName = "aspire";

  # Cole is in the Boston area. The locale stays en_US.UTF-8 (shared).
  time.timeZone = "America/New_York";

  # Whose machine this is (modules/system/user.nix): Cole's. He gets the full
  # home.nix from his clone at /home/calbert/dotfiles. fullName/email/mailbox
  # stay unset (git identity comes from his ~/.gitconfig) and personalTools
  # stays off. uid pinned to the one the account was created with.
  dotfiles.user = {
    name = "calbert";
    uid = 1001;
    description = "Cole";
    seedAgentsFile = true;   # ~/AGENTS.md for Claude Code and Codex, his to edit
  };

  boot.extraModulePackages = [ acp6xMachAspire ];

  # blewf's helper account, for fixing things in person. A second normal user
  # also turns off greetd autologin (modules/system/login.nix), so this
  # machine boots to the tuigreet user picker.
  users.users.blewf = {
    isNormalUser = true;
    uid = 1000;
    description = "Bradley Lewis Fargo";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" ];
  };
  home-manager.users.blewf = import ./helper.nix;

  # amdgpu loads on its own and hardware.graphics (shared) brings Mesa/RADV.
  # Mesa has to come from Hyprland's nixpkgs (the nixpkgs-hypr pin in
  # flake.nix): Hyprland runs on that pin's glibc, and loading the system
  # nixpkgs' newer Mesa killed it at startup ("GLIBC_2.43 not found",
  # CBackend::create() failed). Apps on the newer glibc load the older Mesa
  # fine. The desktop's NVIDIA GBM path doesn't hit this. Drop this once the
  # pin is gone.
  hardware.graphics.package =
    inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.mesa;

  # Resume uses this machine's disk swap, never its zram device.
  boot.resumeDevice = if config.swapDevices == [ ] then ""
    else (builtins.head config.swapDevices).device;

  # This APU cannot reliably roll back a hibernation freeze when a wake event
  # arrives. Power off after writing the image instead of using platform mode.
  systemd.sleep.settings.Sleep.HibernateMode = "shutdown";
}
