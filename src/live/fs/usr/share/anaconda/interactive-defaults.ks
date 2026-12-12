ostreecontainer --no-signature-verification --transport containers-storage --url ghcr.io/keift/os

%post --erroronfail
bootc switch --mutate-in-place --transport registry ghcr.io/keift/os:latest
%end