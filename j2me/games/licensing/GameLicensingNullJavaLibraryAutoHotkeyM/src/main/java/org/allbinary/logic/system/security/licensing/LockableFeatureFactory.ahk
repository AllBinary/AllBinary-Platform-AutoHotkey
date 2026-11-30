; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LockableFeatureFactory extends JObject {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LockableFeatureFactory")
            return
        LockableFeatureFactory.f_instance := LockableFeatureFactory().jinit_LockableFeatureFactory_0()
    }

    initFields_LockableFeatureFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_LockableFeatureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LockableFeatureFactory()
        return this
    }
    static getInstance_0() {
        return LockableFeatureFactory.f_instance
    }
    getList_0() {
        return this.f_list
    }
}


