#!/opt/epics/hprf/bin/linux-x86_64/hprfIOC

## You may have to change hptest to something else
## everywhere it appears in this file

# cd /shares/control/epics/hprf
cd /mnt/phys-igisol-control/epics/traprf

< envPaths-linux

# dbLoadDatabase("/usr/lib/epics/dbd/hprf_driver.dbd")
dbLoadDatabase("/opt/epics/hprf/dbd/hprf_driver.dbd")
hprf_driver_registerRecordDeviceDriver(pdbbase)

vxi11Configure("GPIB", "gpiblan2.igisol", 0, "2.0", "gpib0", 0, 0)
#vxi11Configure("SPIGRF", "spig-rf.igisol", 0, "2.0", "inst0", 0, 0)
# vxi11Configure("COOLER", "trap-rf2.igisol", 0, "2.0", "inst0", 0, 0)
#vxi11Configure("TRAPRF11", "trap-rf11.igisol", 0, "2.0", "inst0", 0, 0)

# Removed April 1, 2021
#vxi11Configure("COOLERRFGEN1", "cooler-rfgen-1.igisol", 0, "2.0", "inst0", 0, 0)
#vxi11Configure("COOLERRFGEN2", "cooler-rfgen-2.igisol", 0, "2.0", "inst0", 0, 0)
# ---------

#drvAsynSerialPortConfigure("MOXA", "/dev/ttyr00", 0, 0, 0)
#asynSetOption("MOXA", -1, "baud", "9600")
#asynSetOption("MOXA", -1, "bits", "8")
#asynSetOption("MOXA", -1, "parity", "none")
#asynSetOption("MOXA", -1, "stop", "2")
#asynSetOption("MOXA", -1, "clocal", "Y")
#asynSetOption("MOXA", -1, "crtscts", "N")
#asynOctetSetInputEos("MOXA", -1, "\n")
#asynOctetSetOutputEos("MOXA", -1, "\n")

## asynInterposeEosConfig("GPIB", 3, 1, 1)

hprf_driver_configure("TRAP_RF1", "GPIB", 3, 1)
#hprf_driver_configure("TRAP_RF2", "GPIB", 8, 1)
hprf_driver_configure("TRAP_RF3", "GPIB", 6, 1)
hprf_driver_configure("TRAP_RF4", "GPIB", 5, 1)
hprf_driver_configure("TRAP_RF5", "GPIB", 2, 1)
# RF6 (amp mod for Ramsey exc. remove 05/2018
# hprf_driver_configure("TRAP_RF6", "GPIB", 4, 1)

hprf_driver_configure("TRAP_RF7_8", "GPIB", 1, 1)

# Remove 2022-10-19
hprf_driver_configure("TRAP_RF9_10", "GPIB", 7, 1)
# hprf_driver_configure("COOLER_RF", "COOLER", 2, 1)
# Remove 2022-10-19
# hprf_driver_configure("SPIG_RF", "SPIGRF", 1)

# Removed April 1, 2021
#hprf_driver_configure("COOLER_RF_GEN_1", "COOLERRFGEN1", 1)
#hprf_driver_configure("COOLER_RF_GEN_2", "COOLERRFGEN2", 1)

# hprf_driver_configure("COOLER_RF", "MOXA", 0)

## Load record instances
## dbLoadRecords("../../db/hptest.db","user=jahakala")

dbLoadTemplate "rf.substitutions"
iocInit()

## asynOctetConnect("myid", "GPIB", 3, 1, 80)
## asynOctetWrite("myid", "*IDN?")
## asynOctetRead("myid")

# Dump all active PVs to file, Tommi 2017-01-10
dbl > /mnt/phys-igisol-control/epics/all_PVs_listed/traprf_PV_list.txt

