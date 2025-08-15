#!/bin/sh -

firmware_load_start() {
    # Change the name of the firmware
    echo -n ${firmware_file}.elf >/sys/class/remoteproc/remoteproc0/firmware

    # Restart firmware
    echo start >/sys/class/remoteproc/remoteproc0/state

    echo "Booting fw image ${firmware_file}.elf" >/dev/kmsg
}

firmware_load_stop() {
    # Stop the firmware
    echo stop >/sys/class/remoteproc/remoteproc0/state
    echo "Stoping fw image ${firmware_file}.elf" >/dev/kmsg
}

firmware_file="$2"

case "$1" in
start)
    firmware_load_stop
    firmware_load_start
    ;;
stop)
    firmware_load_stop
    ;;
restart)
    firmware_load_stop
    firmware_load_start
    ;;
*)
    echo "HELP: $0 [start|stop|restart]"
    ;;
esac

exit 0
