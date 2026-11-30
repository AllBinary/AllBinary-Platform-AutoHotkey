; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class Unknown extends JObject {
    static jinterfaces := " HardwareComponentInterface "
    f_data := JNull

    initFields_Unknown() {
    }
    jinit_Unknown_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_Unknown()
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


