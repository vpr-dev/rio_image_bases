#!/bin/bash

# this is for locally running
# for prod, contact ITS go get a signed certificate

folderP=".cert"
if [ ! -d "${folderP}" ]; then
  mkdir -p ${folderP}
fi

openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
       -keyout ${folderP}/cert.key \
       -out ${folderP}/cert.pem \
       -subj "/C=CA/ST=BC/L=Burnaby/O=Local/OU=Local/CN=Localhost"