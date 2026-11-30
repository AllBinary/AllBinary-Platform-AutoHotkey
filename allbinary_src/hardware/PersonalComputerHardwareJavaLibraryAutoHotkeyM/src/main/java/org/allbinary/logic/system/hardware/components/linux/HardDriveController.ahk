; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.linux

class HardDriveController extends JObject {
    static jinterfaces := " HardwareComponentInterface HardDriveControllerInterface "
    f_data := JNull

    initFields_HardDriveController() {
    }
    jinit_HardDriveController_1(l_data) {
        this.jinit_JObject_0()
        this.initFields_HardDriveController()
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


