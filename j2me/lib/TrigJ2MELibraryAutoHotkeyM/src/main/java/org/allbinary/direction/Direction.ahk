; Generated Code Do Not Modify
; package org.allbinary.direction

class Direction extends JObject {
    f_name := JNull
    f_otherName := JNull
    f_value := 0
    f_frameFactor := 0
    static f_directionArray := JNull

    static __New() {
        if (this.Prototype.__Class != "Direction")
            return
        Direction.f_directionArray := JR.newArray(13, JNull)
    }

    initFields_Direction() {
    }
    jinit_Direction_4(l_name, l_otherName, l_value, l_frameFactor) {
        this.jinit_JObject_0()
        this.initFields_Direction()
        this.f_name := l_name
        this.f_otherName := l_otherName
        this.f_value := l_value
        this.f_frameFactor := l_frameFactor
        Direction.f_directionArray[l_value + 1] := this
        return this
    }
    static getInstance_1(l_direction) {
        return Direction.f_directionArray[l_direction + 1]
    }
    getValue_0() {
        return this.f_value
    }
    getFrameFactor_0() {
        return this.f_frameFactor
    }
    getOtherName_0() {
        return this.f_otherName
    }
    getName_0() {
        return this.f_name
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Direction: ")
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(" Or: ")
        l_stringBuffer.append_1(this.getOtherName_0())
        l_stringBuffer.append_1(" Value: ")
        l_stringBuffer.appendint_1(this.f_value)
        return l_stringBuffer.toString_0()
    }
}


