; Generated Code Do Not Modify
; package org.allbinary.thirdparty.store

class ThirdPartyStoreFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThirdPartyStoreFactory")
            return
        ThirdPartyStoreFactory.f_instance := NoThirdPartyStore().jinit_NoThirdPartyStore_0()
    }

    initFields_ThirdPartyStoreFactory() {
    }
    static getInstance_0() {
        return ThirdPartyStoreFactory.f_instance
    }
    jinit_ThirdPartyStoreFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ThirdPartyStoreFactory()
        return this
    }
}


