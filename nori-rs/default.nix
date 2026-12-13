{
  aws-lc,
  lib,
  mold,
  oniguruma,
  openssl,
  pkg-config,
  rustPlatform,
  ...
}: rustPlatform.buildRustPackage (_: {
  pname = "nori-rs";
  version = "0.0.0";

  cargoLock.lockFile = ./Cargo.lock;
  doCheck = false;
  src = ./.;

  nativeBuildInputs = [
    mold
    pkg-config
  ];

  buildInputs = [
    aws-lc
    oniguruma
    openssl
  ];

  #PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig:$PKG_CONFIG_PATH";
  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath [ openssl ]}";

  cargoLock.outputHashes = {
    "crossterm-0.29.0" = "sha256-CuoDnDiCbmDghwXAqfwWVsunbuyD4lIm81vUYMMU1ws=";
  };

  meta = with lib; {
    description = "Nori command‑line interface rust implementation";
    license = licenses.asl20;
    homepage = "https://github.com/tilework-tech/nori-cli";
  };
})
