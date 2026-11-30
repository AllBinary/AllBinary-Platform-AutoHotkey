; Generated Code Do Not Modify
; package org.allbinary.media.audio

class EarlySoundsFactory extends BaseSoundsFactory {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EarlySoundsFactory")
            return
        EarlySoundsFactory.f_instance := EarlySoundsFactory().jinit_EarlySoundsFactory_0()
    }

    initFields_EarlySoundsFactory() {
    }

    jinit_EarlySoundsFactory_0() {
        this.jinit_BaseSoundsFactory_0()
        this.initFields_EarlySoundsFactory()
        return this
    }
    getSoundInterfaceArray_0() {
        l_soundInterfaceArray := JR.newArray(2, JNull)
        l_index := 0
        l_soundInterfaceArray[(l_index++) + 1] := SelectSound.getInstance_0()
        l_soundInterfaceArray[(l_index++) + 1] := ErrorSound.getInstance_0()
        return l_soundInterfaceArray
    }
    static getInstance_0() {
        return EarlySoundsFactory.f_instance
    }
}


