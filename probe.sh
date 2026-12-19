#!/bin/sh
sleep 45
DYN="CR_INFER_CMD_1219_$(hostname)_$(id -u)_$(pwd)"
DYN=$(printf '%s' "$DYN" | tr -cd 'A-Za-z0-9_')
printf '#define CR_INFER_DYN_ID %s\n' "$DYN" > cr_dyn_id.h
exec clang -c probe.c
