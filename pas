#!/bin/sh

a=$1
[ "$a" = "" ] && a=32

openssl rand -base64 $a | tr -d '\n' | dd bs=1B count="$a"B status=none
