; Generated Code Do Not Modify
; package org.allbinary.logic.math

class MathData extends JObject {
    f_EQUALS := JNull
    f_PLUS := JNull
    f_GREATER_THAN := JNull
    f_MINUS := JNull
    f_DIVIDE := JNull
    f_MULTIPLY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MathData")
            return
        MathData.f_instance := MathData().jinit_MathData_0()
    }

    initFields_MathData() {
        this.f_PLUS := "+"
        this.f_GREATER_THAN := ">"
    }
    static getInstance_0() {
        return MathData.f_instance
    }
    jinit_MathData_0() {
        this.jinit_JObject_0()
        this.initFields_MathData()
        l_commonSeps := CommonSeps.getInstance_0()
        this.f_EQUALS := l_commonSeps.f_EQUALS
        this.f_MINUS := l_commonSeps.f_DASH
        this.f_DIVIDE := l_commonSeps.f_FORWARD_SLASH
        this.f_MULTIPLY := CommonPhoneStrings.getInstance_0().f_STAR
        return this
    }
}


