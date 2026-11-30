; Generated Code Do Not Modify
; package org.allbinary.logic.java.number

class LongData extends JObject {
    static f_MAX_LONG_LENGTH := 0

    static __New() {
        if (this.Prototype.__Class != "LongData")
            return
        LongData.f_MAX_LONG_LENGTH := Long.f_MAX_VALUE.toString_0().length_0()
    }

    initFields_LongData() {
    }
    jinit_LongData_0() {
        this.jinit_JObject_0()
        this.initFields_LongData()
        return this
    }
}


