#!/bin/bash
mkdir -p sim

xrun -sv \
  tb/noc_test_pkg.sv \
  tb/tb_noc_top.sv \
  rtl/*.v \
  -timescale 1ns/1ps \
  -access +r \
  -l sim/xrun.log