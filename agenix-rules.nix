let
  identity = import ./identity.nix;
in
{
  "secrets/acme.age".publicKeys = with identity; [
    machines.hopper.age.publicKey
    machines.lamport.age.publicKey
  ];
  "secrets/grafana.age".publicKeys = with identity; [
    machines.hopper.age.publicKey
    machines.lamport.age.publicKey
  ];
  "secrets/knot.age".publicKeys = with identity; [
    machines.hopper.age.publicKey
    machines.lee.age.publicKey
  ];
}
