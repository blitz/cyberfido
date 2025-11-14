{
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  openssl,
  cryptsetup,
  tpm2-tss,
  go,                           # for libfdo-data documentation
  sqlite,
  postgresql,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "fido-device-onboard-rs";
  version = "0.5.5";

  # https://github.com/fdo-rs/fido-device-onboard-rs
  src = fetchFromGitHub {
    owner = "fdo-rs";
    repo = "fido-device-onboard-rs";
    tag = "v${finalAttrs.version}";
    hash = "sha256-/r6/fhOOl/DNmCqJg+0nbK5bNHgUpD766utGIUr4JtE=";
  };

  nativeBuildInputs = [
    pkg-config
    rustPlatform.bindgenHook
    go
  ];

  buildInputs = [
    openssl
    cryptsetup
    tpm2-tss
    sqlite
    postgresql.lib
  ];

  # Otherwise, unit tests run in Release mode (without overflow checks etc).
  checkType = "debug";
  
  checkFlags = [
    # They try to create symlinks to libfdo-data?
    "--skip=ownershipvoucher::tests::dont_crash_on_empty_ov"
    "--skip=ownershipvoucher::tests::test_ownershipvoucher_parsing"
    "--skip=ownershipvoucher::tests::test_ownershipvoucher_parsing_many"

    # Require a database
    "--skip=sqlite::tests::test_manufacturer_database"
    "--skip=sqlite::tests::test_owner_database"
    "--skip=sqlite::tests::test_rendezvous_database"
  ];

  cargoHash = "sha256-GO4lGlYigWLrVmaVeHphmQJQ2ySuwiOORsL38CZhA84=";
})
