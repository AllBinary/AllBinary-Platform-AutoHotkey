; Generated Code Do Not Modify
; package org.allbinary.game.layer.capital.event

class CapitalEvent extends AllBinaryEventObject {
    f_value := 0

    initFields_CapitalEvent() {
    }
    jinit_CapitalEvent_1(l_anyType) {
        this.jinit_AllBinaryEventObject_1(l_anyType)
        this.initFields_CapitalEvent()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("CapitalEvent: Value: `n")
        l_stringBuffer.appendint_1(this.getValue_0())
        return l_stringBuffer.toString_0()
    }
    getValue_0() {
        return this.f_value
    }
    setValue_1(l_value) {
        this.f_value := l_value
    }
}


