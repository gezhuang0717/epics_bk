#!/bin/sh
EPICS_HOST_ARCH=linux-x86_64
export EPICS_HOST_ARCH

LD_LIBRARY_PATH=/opt/ace-6.2.6/linux_amd64/lib
export LD_LIBRARY_PATH

../../bin/linux-x86_64/hprfIOC rf-linux.cmd

