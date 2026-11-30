; Generated Code Do Not Modify
; package org.allbinary.game.part

class PartInterfaceUtil extends JObject {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PartInterfaceUtil")
            return
        PartInterfaceUtil.f_SINGLETON := JR.newArray(0, JNull)
    }

    initFields_PartInterfaceUtil() {
    }

    jinit_PartInterfaceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PartInterfaceUtil()
        return this
    }
    static getZeroArray_0() {
        return PartInterfaceUtil.f_SINGLETON
    }
}


