; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonLocationHelper extends JObject {
    f_totalColumns := 0
    f_totalRows := 0
    f_columnsRemainder := 0
    f_rowsRemainder := 0
    f_columnsRemainderHalf := 0
    f_rowsRemainderHalf := 0

    initFields_TouchButtonLocationHelper() {
    }
    jinit_TouchButtonLocationHelper_0() {
        this.jinit_JObject_0()
        this.initFields_TouchButtonLocationHelper()
        l_buttonSize := CommonButtons.getInstance_0().f_STANDARD_BUTTON_SIZE
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_totalColumns := Math.round_1(JR.f32(JR.fdiv(JR.f32(l_displayInfo.getLastWidth_0()), JR.f32(l_buttonSize))))
        this.f_totalRows := Math.round_1(JR.f32(JR.fdiv(JR.f32(l_displayInfo.getLastHeight_0()), JR.f32(l_buttonSize))))
        this.f_columnsRemainder := Mod(l_displayInfo.getLastWidth_0(), l_buttonSize)
        this.f_columnsRemainderHalf := ((this.f_columnsRemainder >> ((1) & 31)))
        this.f_rowsRemainder := Mod(l_displayInfo.getLastHeight_0(), l_buttonSize)
        this.f_rowsRemainderHalf := ((this.f_rowsRemainder >> ((1) & 31)))
        return this
    }
    getTotalColumns_0() {
        return this.f_totalColumns
    }
    getTotalRows_0() {
        return this.f_totalRows
    }
    getColumnsRemainder_0() {
        return this.f_columnsRemainder
    }
    getRowsRemainder_0() {
        return this.f_rowsRemainder
    }
    getColumnsRemainderHalf_0() {
        return this.f_columnsRemainderHalf
    }
    getRowsRemainderHalf_0() {
        return this.f_rowsRemainderHalf
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("totalColumns: ")
        l_stringBuffer.appendint_1(this.f_totalColumns)
        l_stringBuffer.append_1(" totalRows: ")
        l_stringBuffer.appendint_1(this.f_totalRows)
        l_stringBuffer.append_1(" columnsRemainder: ")
        l_stringBuffer.appendint_1(this.f_columnsRemainder)
        l_stringBuffer.append_1(" rowsRemainder: ")
        l_stringBuffer.appendint_1(this.f_rowsRemainder)
        l_stringBuffer.append_1(" columnsRemainderHalf: ")
        l_stringBuffer.appendint_1(this.f_columnsRemainderHalf)
        l_stringBuffer.append_1(" rowsRemainderHalf: ")
        l_stringBuffer.appendint_1(this.f_rowsRemainderHalf)
        return l_stringBuffer.toString_0()
    }
}


