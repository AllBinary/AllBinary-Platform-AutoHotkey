; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware.components.interfaces

class NoHardwareComponent extends JObject {
    static jinterfaces := " HardwareComponentInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoHardwareComponent")
            return
        NoHardwareComponent.f_instance := NoHardwareComponent().jinit_NoHardwareComponent_0()
    }

    initFields_NoHardwareComponent() {
    }

    jinit_NoHardwareComponent_0() {
        this.jinit_JObject_0()
        this.initFields_NoHardwareComponent()
        return this
    }
    static getInstance_0() {
        return NoHardwareComponent.f_instance
    }
    compareTo_1(l_componentInterface) {
        if ((JR.eq(this, l_componentInterface))) {
            return true
        }
        return false
    }
    toString_0() {
        return StringUtil.getInstance_0().f_NULL_STRING
    }
}


