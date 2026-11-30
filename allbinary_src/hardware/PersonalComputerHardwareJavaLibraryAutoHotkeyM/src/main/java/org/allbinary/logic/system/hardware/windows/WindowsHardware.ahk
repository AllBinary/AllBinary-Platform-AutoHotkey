; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.windows

class WindowsHardware extends JObject {
    static jinterfaces := " HardwareInterface "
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
    f_componentFactory := JNull

    initFields_WindowsHardware() {
        this.f_NAME := "Windows Hardware Profile"
        this.f_MINHARDWARE := 0
        this.f_componentFactory := ComponentFactory.getInstance_0()
    }
    jinit_WindowsHardware_0() {
        this.jinit_JObject_0()
        this.initFields_WindowsHardware()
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
            if ((this.f_componentInterfaceVector.size_0() < this.f_MINHARDWARE)) {
                throw JR.throwable(Exception().jinit_Exception_1("Not Enough Data For A Valid License On Windows"))
            }
        } catch Any as jcaughtN69597e {
            jcaughtN69597 := JR.caught(jcaughtN69597e)
            if (JR.instanceOf(jcaughtN69597, "Exception")) {
                l_e := jcaughtN69597
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69597
            }
        }
        return this
    }
    getComponentType_1(l_component) {
        if ((l_component.indexOf_1(this.f_componentFactory.f_ETHERNET.toString_0()) >= 0)) {
            return this.f_componentFactory.f_ETHERNET.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_BRIDGE.toString_0()) >= 0)) {
            return this.f_componentFactory.f_BRIDGE.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_IDE.toString_0()) >= 0)) {
            return this.f_componentFactory.f_IDE.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_MULTIMEDIA.toString_0()) >= 0)) {
            return this.f_componentFactory.f_MULTIMEDIA.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_SCSI.toString_0()) >= 0)) {
            return this.f_componentFactory.f_SCSI.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_USB.toString_0()) >= 0)) {
            return this.f_componentFactory.f_USB.toString_0()
        } else if ((l_component.indexOf_1(this.f_componentFactory.f_VGA.toString_0()) >= 0)) {
            return this.f_componentFactory.f_VGA.toString_0()
        } else {
            return JNull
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
        jforN72079 := true
        while ((jforN72079 ? (jforN72079 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_componentInterface := this.f_componentInterfaceVector.get_1(l_index)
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
}


