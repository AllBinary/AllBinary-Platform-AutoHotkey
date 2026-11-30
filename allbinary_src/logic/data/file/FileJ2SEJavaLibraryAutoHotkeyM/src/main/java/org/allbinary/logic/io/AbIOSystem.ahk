; Generated Code Do Not Modify
; package org.allbinary.logic.io

class AbIOSystem extends JObject {
    f_type := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbIOSystem")
            return
        AbIOSystem.f_instance := AbIOSystem().jinit_AbIOSystem_0()
    }

    initFields_AbIOSystem() {
        this.f_type := "java.io"
    }

    jinit_AbIOSystem_0() {
        this.jinit_JObject_0()
        this.initFields_AbIOSystem()
        return this
    }
    static getInstance_0() {
        return AbIOSystem.f_instance
    }
    getType_0() {
        return this.f_type
    }
    isType_1(l_type) {
        if ((this.f_type.compareTo_1(l_type) == 0)) {
            return true
        } else {
            return false
        }
    }
}


