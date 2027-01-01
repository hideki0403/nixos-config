{ ... }:
let
  windowsEspPartuuid = "2207e556-905f-41c3-b243-d1d0e28bf15f";
in
{
  boot.loader.limine.extraEntries = ''
    /Windows
      protocol: efi
      path: guid(${windowsEspPartuuid}):/EFI/Microsoft/Boot/bootmgfw.efi
  '';
}
