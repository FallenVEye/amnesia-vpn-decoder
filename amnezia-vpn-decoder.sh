#!/bin/bash

# Remove protocol prefix, decode from base64url, trim first 4 bytes(content length), decompress with zlib
echo -n "$1" | sed "s/vpn:\/\///g" | basenc --base64url -d | tail -c +5 | pigz -zd
