; Generated Code Do Not Modify
; package org.allbinary.logic.java.character

class CharArrayFactory extends JObject {
    f_zeroCharArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CharArrayFactory")
            return
        CharArrayFactory.f_instance := CharArrayFactory().jinit_CharArrayFactory_0()
    }

    initFields_CharArrayFactory() {
        this.f_zeroCharArray := JR.newArray(0, 0)
    }

    jinit_CharArrayFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CharArrayFactory()
        return this
    }
    static getInstance_0() {
        return CharArrayFactory.f_instance
    }
    getZeroCharArray_0() {
        return this.f_zeroCharArray
    }
}


