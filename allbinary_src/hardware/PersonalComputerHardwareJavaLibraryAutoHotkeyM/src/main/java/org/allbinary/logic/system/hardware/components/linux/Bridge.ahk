; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class Bridge extends JObject {
    static jinterfaces := " HardwareComponentInterface BridgeInterface "
    f_data := JNull

    initFields_Bridge() {
    }
    jinit_Bridge_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_Bridge()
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


