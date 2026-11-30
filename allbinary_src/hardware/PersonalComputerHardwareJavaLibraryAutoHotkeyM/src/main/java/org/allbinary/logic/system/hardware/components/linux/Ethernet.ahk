; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class Ethernet extends JObject {
    static jinterfaces := " HardwareComponentInterface EthernetInterface "
    f_data := JNull

    initFields_Ethernet() {
    }
    jinit_Ethernet_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_Ethernet()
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


