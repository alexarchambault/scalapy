#!/bin/bash

set -e # exit with nonzero exit code if anything fails

openssl aes-256-cbc -K $encrypted_key -iv $encrypted_iv -in secrets.tar.enc -out secrets.tar -d

tar xvf secrets.tar

# Mill imports the key in gpg, and signs the artifacts with it
export MILL_PGP_SECRET_BASE64="$(base64 -w0 publishing-setup/private.key)"
export MILL_PGP_PASSPHRASE="$PGP_PASSPHRASE"

# MILL_SONATYPE_USERNAME and MILL_SONATYPE_PASSWORD must hold a Sonatype Central Portal user token
./mill mill.javalib.SonatypeCentralPublishModule/publishAll
