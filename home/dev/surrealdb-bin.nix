{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  glibc,
  gcc-unwrapped,
  lib,
}:
stdenv.mkDerivation rec {
  pname = "surrealdb-bin";
  version = "3.3.5";

  src = fetchurl {
    url = "https://github.com/surrealdb/surrealdb/releases/download/v${version}/surreal-v${version}.linux-amd64.tgz";
    hash = "sha256:8f3bc163405085343fc6db9746a8e0cd55503c939802ad2b35a466675a9c09cf";
  };

  nativeBuildInputs = [autoPatchelfHook];
  buildInputs = [
    glibc
    gcc-unwrapped
  ];

  unpackPhase = ''
    tar -xzf $src
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    install -m755 surreal $out/bin/surreal
    runHook postInstall
  '';

  meta = with lib; {
    description = "SurrealDB - scalable document-graph database";
    homepage = "https://surrealdb.com";
    license = licenses.bsl11;
    platforms = ["x86_64-linux"];
    mainProgram = "surreal";
  };
}
