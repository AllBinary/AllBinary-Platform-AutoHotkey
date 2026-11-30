; Generated Code Do Not Modify
; package org.allbinary.thirdparty.store

class ThirdPartyMessageFactory extends JObject {
    f_AUTHORIZED := JNull
    f_NOT_AUTHORIZED := JNull
    f_LINKAGE_ERROR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThirdPartyMessageFactory")
            return
        ThirdPartyMessageFactory.f_instance := ThirdPartyMessageFactory().jinit_ThirdPartyMessageFactory_0()
    }

    initFields_ThirdPartyMessageFactory() {
        this.f_AUTHORIZED := "Authorized"
        this.f_NOT_AUTHORIZED := "Not Authorized"
        this.f_LINKAGE_ERROR := "Linkage Error"
    }

    jinit_ThirdPartyMessageFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ThirdPartyMessageFactory()
        return this
    }
    static getInstance_0() {
        return ThirdPartyMessageFactory.f_instance
    }
}


