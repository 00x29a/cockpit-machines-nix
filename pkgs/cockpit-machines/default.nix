{
  lib,
  stdenv,
  fetchzip,
  gettext,
  libvirt,
  virt-manager,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "cockpit-machines";
  version = "346";

  src = fetchzip {
    url = "https://github.com/cockpit-project/cockpit-machines/releases/download/${finalAttrs.version}/cockpit-machines-${finalAttrs.version}.tar.xz";
    hash = "sha256-Hc3M4JB+RHzABIKRQtvD4SyErh4CbY2ZV69lLerZDvw=";
  };

  nativeBuildInputs = [gettext];

  # upstream expects to build assets and translations
  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX="
  ];

  # Upstream only shows the menu when libvirt D-Bus policy exists at a FHS path.
  # On NixOS that file isn't at /usr/share, so adjust the condition to something
  # that reliably exists when libvirt tooling is present.
  postInstall = ''
    substituteInPlace "$out/share/cockpit/machines/manifest.json" \
      --replace-fail "/usr/share/dbus-1/system.d/org.libvirt.conf" "/run/current-system/sw/bin/virsh"
  '';

  # NixOS `services.cockpit.plugins` links `/etc/cockpit/bin` from these packages'
  # `/bin` dirs, making them available to cockpit at runtime.
  passthru.cockpitPath = [
    libvirt
    virt-manager
  ];

  meta = {
    description = "Cockpit UI for virtual machines";
    homepage = "https://github.com/cockpit-project/cockpit-machines";
    license = lib.licenses.lgpl21Plus;
    platforms = lib.platforms.linux;
  };
})
