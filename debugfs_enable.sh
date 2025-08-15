#!/bin/sh -

mount -t debugfs none /sys/kernel/debug

echo -n 'file stm32_rproc.c +p' >/sys/kernel/debug/dynamic_debug/control
echo -n 'file remoteproc*.c +p' >/sys/kernel/debug/dynamic_debug/control

cat /sys/kernel/debug/remoteproc/remoteproc0/trace0
