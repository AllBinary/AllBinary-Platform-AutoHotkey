; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware

class HardwareFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HardwareFactory")
            return
        HardwareFactory.f_instance := HardwareFactory().jinit_HardwareFactory_0()
    }

    initFields_HardwareFactory() {
    }
    static getInstance_0() {
        return HardwareFactory.f_instance
    }
    jinit_HardwareFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HardwareFactory()
        return this
    }
    static getInstance_1(l_os) {
        try {
            l_operatingSystems := OperatingSystems.getInstance_0()
            if ((JR.eq(l_os.getName_0().compareTo_1(l_operatingSystems.f_LINUX), 0))) {
                return LinuxHardware().jinit_LinuxHardware_0()
            } else if ((l_os.getName_0().indexOf_1(l_operatingSystems.f_WINDOWS) >= 0)) {
                return WindowsHardware().jinit_WindowsHardware_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1(("No Hardware Imp for: " . l_os.getName_0())))
        } catch Any as jcaughtN68204e {
            jcaughtN68204 := JR.caught(jcaughtN68204e)
            if (JR.instanceOf(jcaughtN68204, "Exception")) {
                l_e := jcaughtN68204
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68204
            }
        }
    }
}


