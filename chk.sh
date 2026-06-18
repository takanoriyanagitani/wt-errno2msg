#!/bin/bash

wsm=./opt.wasm
wsm=./eno2msg.wasm

eno2int32le(){
  local eno
  eno=$1
  readonly eno

  ifun='import functools;'
  isys='import sys;'
  istr='import struct;'

  imports="${ifun} ${isys} ${istr}"

  echo $eno | python3 -c "${imports}"' functools.reduce(
    lambda state, f: f(state),
    [
      int,
      struct.Struct("<i").pack,
      sys.stdout.buffer.write,
    ],
    sys.stdin.read(),
  )'
}

eno2msg(){
  local errno
  errno=$1
  readonly errno

  printf 'errno: %s: ' "${errno}"
  eno2int32le ${errno} | wazero run "${wsm}"
}

eno2msg 0
eno2msg 1
eno2msg 2
eno2msg 27
eno2msg 76
