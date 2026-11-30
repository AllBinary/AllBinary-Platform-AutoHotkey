; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.linux

class LinuxHardware extends JObject {
    static jinterfaces := " HardwareInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_componentInterfaceVector := JNull
    f_videoInterfaceVector := JNull
    f_hardDriveControllerInterfaceVector := JNull
    f_cpuInterfaceVector := JNull
    f_usbInterfaceVector := JNull
    f_ethernetInterfaceVector := JNull
    f_multimediaInterfaceVector := JNull
    f_fireWireInterfaceVector := JNull
    f_bridgeInterfaceVector := JNull
    f_hardDriveInterfaceVector := JNull
    f_macInterfaceVector := JNull
    f_monitorInterfaceVector := JNull
    f_NAME := JNull
    f_MINHARDWARE := 0
    static f_PCIFILE := "/proc/pci"

    initFields_LinuxHardware() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_NAME := "Linux Hardware Profile"
        this.f_MINHARDWARE := 5
    }
    jinit_LinuxHardware_1(l_path) {
        this.jinit_JObject_0()
        this.initFields_LinuxHardware()
        this.init_1(l_path)
        return this
    }
    jinit_LinuxHardware_0() {
        this.jinit_JObject_0()
        this.initFields_LinuxHardware()
        this.init_1(LinuxHardware.f_PCIFILE)
        if ((this.f_componentInterfaceVector.size_0() < this.f_MINHARDWARE)) {
            throw JR.throwable(Exception().jinit_Exception_1("Not Enough Data For A Valid License On Linux"))
        }
        l_cpu := Cpu().jinit_Cpu_0()
        if ((l_cpu != JNull)) {
            this.f_cpuInterfaceVector.add_1(l_cpu)
            this.f_componentInterfaceVector.add_1(l_cpu)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
            this.f_logUtil.putF_3(("Hardware Data: " . this.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    init_1(l_filePath) {
        l_lineNumberReader := JNull
        try {
            this.init_2(l_lineNumberReader, l_filePath)
        } catch Any as jcaughtN91020e {
            jcaughtN91020 := JR.caught(jcaughtN91020e)
            if (JR.instanceOf(jcaughtN91020, "Exception")) {
                l_e := jcaughtN91020
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                this.f_logUtil.put_4(("Hardware Data: " . this.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN91020
            }
        }
    }
    init_2(l_lineNumberReader, l_filePath) {
        try {
            this.f_componentInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_videoInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_hardDriveControllerInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_cpuInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_usbInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_ethernetInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_multimediaInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_fireWireInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_bridgeInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_hardDriveInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_macInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_monitorInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_pciFile := FileReader().jinit_FileReader_1(l_filePath)
            l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(l_pciFile)
            if ((l_lineNumberReader == JNull)) {
                l_fileVector := SubDirectory.getInstance_0().search_2(l_filePath, AbFile.createAbFile_1(FilePathData.getInstance_0().f_PATH_START))
                if ((!l_fileVector.isEmpty_0())) {
                    l_file := l_fileVector.get_1(0)
                    l_lineNumberReader := LineNumberReader().jinit_LineNumberReader_1(FileReader().jinit_FileReader_1(l_file.getPath_0()))
                }
                if ((l_lineNumberReader == JNull)) {
                    throw JR.throwable(Exception().jinit_Exception_1("No Linux File Data"))
                }
            }
            if ((l_lineNumberReader != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                    this.f_logUtil.putF_3("PCI File Found", this, this.f_commonStrings.f_CONSTRUCTOR)
                }
                l_nextLine := l_lineNumberReader.readLine_0()
                while ((l_nextLine != JNull)) {
                    if (this.isNextHardware_1(l_nextLine)) {
                        break
                    }
                    l_nextLine := l_lineNumberReader.readLine_0()
                }
                while (this.isNextHardware_1(l_nextLine)) {
                    l_componentData := StringMaker().jinit_StringMaker_0()
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                        this.f_logUtil.putF_3(("Found Hardware Device: " . JR.str(this.f_componentInterfaceVector.size_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
                    }
                    l_componentData.append_1(l_nextLine)
                    l_componentData.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
                    l_nextLine := l_lineNumberReader.readLine_0()
                    l_componentType := PCComponentFactory.getInstance_0().getComponentType_1(l_nextLine)
                    while (true) {
                        l_componentData.append_1(l_nextLine)
                        l_componentData.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
                        l_nextLine := l_lineNumberReader.readLine_0()
                        if (((l_nextLine == JNull) || this.isNextHardware_1(l_nextLine))) {
                            break
                        }
                    }
                    l_componentInterface := PCComponentFactory.getInstance_0().getInstance_2(l_componentType, l_componentData.toString_0())
                    if ((l_componentInterface != JNull)) {
                        this.f_componentInterfaceVector.add_1(l_componentInterface)
                    }
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_OS)) {
                    this.f_logUtil.putF_3("Could not load PCI File", this, this.f_commonStrings.f_CONSTRUCTOR)
                }
            }
            l_lineNumberReader.close_0()
        } finally {
            if ((l_lineNumberReader != JNull)) {
                l_lineNumberReader.close_0()
            }
        }
    }
    getMultimedia_1(l_index) {
        return this.f_multimediaInterfaceVector.get_1(l_index)
    }
    getBridge_1(l_index) {
        return this.f_bridgeInterfaceVector.get_1(l_index)
    }
    getCpu_1(l_index) {
        return this.f_cpuInterfaceVector.get_1(l_index)
    }
    getEthernet_1(l_index) {
        return this.f_ethernetInterfaceVector.get_1(l_index)
    }
    getFireWire_1(l_index) {
        return this.f_fireWireInterfaceVector.get_1(l_index)
    }
    getHardDriveController_1(l_index) {
        return this.f_hardDriveControllerInterfaceVector.get_1(l_index)
    }
    getHardDrive_1(l_index) {
        return this.f_hardDriveInterfaceVector.get_1(l_index)
    }
    getMachineAccessControlAddress_1(l_index) {
        return this.f_macInterfaceVector.get_1(l_index)
    }
    getMonitor_1(l_index) {
        return this.f_monitorInterfaceVector.get_1(l_index)
    }
    getUsb_1(l_index) {
        return this.f_usbInterfaceVector.get_1(l_index)
    }
    getVideo_1(l_index) {
        return this.f_videoInterfaceVector.get_1(l_index)
    }
    getComponent_1(l_index) {
        return this.f_componentInterfaceVector.get_1(l_index)
    }
    toString_0() {
        l_hardwareBuffer := StringMaker().jinit_StringMaker_0()
        l_size := this.f_componentInterfaceVector.size_0()
        l_index := 0
        jforN94638 := true
        while ((jforN94638 ? (jforN94638 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_componentInterface := this.f_componentInterfaceVector.get_1(l_index)
            l_hardwareBuffer.append_1("Component ")
            l_hardwareBuffer.appendint_1(l_index)
            l_hardwareBuffer.append_1(": `n")
            l_hardwareBuffer.append_1(l_componentInterface.toString_0())
            l_hardwareBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        }
        return l_hardwareBuffer.toString_0()
    }
    compareTo_1(l_hardwareInterface) {
        return true
    }
    difference_1(l_hardwareInterface) {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    isNextHardware_1(l_nextLine) {
        if ((l_nextLine != JNull)) {
            l_index := l_nextLine.indexOf_1("Bus")
            if (((l_index >= 0) && (l_index < 4))) {
                return true
            }
        }
        return false
    }
}


