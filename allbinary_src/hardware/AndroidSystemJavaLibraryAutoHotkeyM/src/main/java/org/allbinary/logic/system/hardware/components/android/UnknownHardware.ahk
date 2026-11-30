; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.android

class UnknownHardware extends JObject {
    static jinterfaces := " HardwareComponentInterface "
    f_data := JNull

    initFields_UnknownHardware() {
    }
    jinit_UnknownHardware_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_UnknownHardware()
        this.f_data := l_data
        return this
    }
    compareTo_1(l_componentInterface) {
        return true
    }
    toString_0() {
        return this.f_data
    }
}


