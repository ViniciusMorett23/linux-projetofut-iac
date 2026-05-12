#!/bin/bash 

echo "criando diretorios..."

mkdir /publica
mkdir /flu
mkdir /fla

echo "criando grupos..."

groupadd GRP-FLU
groupadd GRP-FLA

echo "criando usuarios..."

useradd cano -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLU
useradd hulk -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLU
useradd acosta -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLU

useradd pedro -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLA
useradd rossi -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLA
useradd varela -m -s /bin/bash -p $(openssl passwd -6 123) -G GRP-FLA

echo "concedindo permissoes para grupos..."

chown root:GRP-FLU /flu
chown root:GRP-FLA /fla

chmod 770 /publica
chmod 770 /flu
chmod 770 /fla
