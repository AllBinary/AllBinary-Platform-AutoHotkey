; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware

class NoHardware extends JObject {
    static jinterfaces := " HardwareInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoHardware")
            return
        NoHardware.f_instance := NoHardware().jinit_NoHardware_0()
    }

    initFields_NoHardware() {
    }

    jinit_NoHardware_0() {
        this.jinit_JObject_0()
        this.initFields_NoHardware()
        return this
    }
    static getInstance_0() {
        return NoHardware.f_instance
    }
    getComponent_1(l_index) {
        return NoHardwareComponent.getInstance_0()
    }
    toString_0() {
        return "No Hardware"
    }
    compareTo_1(l_hardwareInterface) {
        return true
    }
    difference_1(l_hardwareInterface) {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
}


