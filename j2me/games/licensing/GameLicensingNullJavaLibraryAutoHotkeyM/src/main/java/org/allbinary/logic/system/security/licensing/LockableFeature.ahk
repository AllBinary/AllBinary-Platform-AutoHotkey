; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LockableFeature extends JObject {
    f_name := JNull

    initFields_LockableFeature() {
    }
    jinit_LockableFeature_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_LockableFeature()
        this.f_name := l_name
        return this
    }
    getName_0() {
        return this.f_name
    }
}


