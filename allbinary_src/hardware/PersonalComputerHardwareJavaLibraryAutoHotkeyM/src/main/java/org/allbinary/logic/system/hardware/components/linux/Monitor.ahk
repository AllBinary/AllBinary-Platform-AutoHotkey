; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class Monitor extends JObject {
    static jinterfaces := " HardwareComponentInterface MonitorInterface "
    f_data := JNull

    initFields_Monitor() {
    }
    jinit_Monitor_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_Monitor()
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


