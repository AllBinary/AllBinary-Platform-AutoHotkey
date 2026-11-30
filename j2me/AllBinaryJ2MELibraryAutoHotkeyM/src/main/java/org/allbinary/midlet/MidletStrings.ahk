; Generated Code Do Not Modify
; package org.allbinary.midlet

class MidletStrings extends JObject {
    f_COMMAND_ACTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MidletStrings")
            return
        MidletStrings.f_instance := MidletStrings().jinit_MidletStrings_0()
    }

    initFields_MidletStrings() {
        this.f_COMMAND_ACTION := "commandAction"
    }

    jinit_MidletStrings_0() {
        this.jinit_JObject_0()
        this.initFields_MidletStrings()
        return this
    }
    static getInstance_0() {
        return MidletStrings.f_instance
    }
}


