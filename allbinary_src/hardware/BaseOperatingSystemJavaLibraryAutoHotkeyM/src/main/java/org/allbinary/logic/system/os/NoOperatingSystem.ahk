; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class NoOperatingSystem extends GenericOperatingSystem {
    static f_NO_OPERATING_SYSTEM := JNull

    static __New() {
        if (this.Prototype.__Class != "NoOperatingSystem")
            return
        NoOperatingSystem.f_NO_OPERATING_SYSTEM := GenericOperatingSystem().jinit_GenericOperatingSystem_0()
    }

    initFields_NoOperatingSystem() {
    }
    jinit_NoOperatingSystem_0() {
        this.jinit_GenericOperatingSystem_0()
        this.initFields_NoOperatingSystem()
        return this
    }
}


