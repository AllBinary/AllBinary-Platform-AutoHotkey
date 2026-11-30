; Generated Code Do Not Modify
; package org.allbinary.logic.java.characters

class CharacterSetData extends JObject {
    f_US_ASCII := JNull
    f_ISO_8859_1 := JNull
    f_UTF_8 := JNull
    f_UTF_16 := JNull
    f_UTF_16BE := JNull
    f_UTF_16LE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CharacterSetData")
            return
        CharacterSetData.f_instance := CharacterSetData().jinit_CharacterSetData_0()
    }

    initFields_CharacterSetData() {
        this.f_US_ASCII := "US-ASCII"
        this.f_ISO_8859_1 := "ISO-8859-1"
        this.f_UTF_8 := "UTF-8"
        this.f_UTF_16 := "UTF-16"
        this.f_UTF_16BE := "UTF-16BE"
        this.f_UTF_16LE := "UTF-16LE"
    }
    static getInstance_0() {
        return CharacterSetData.f_instance
    }
    jinit_CharacterSetData_0() {
        this.jinit_JObject_0()
        this.initFields_CharacterSetData()
        return this
    }
}


