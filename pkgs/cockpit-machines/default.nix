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
