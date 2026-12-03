; Generated Code Do Not Modify
; package org.allbinary.logic.io

class NullWriter extends Writer {
    static f_NULL_WRITER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullWriter")
            return
        NullWriter.f_NULL_WRITER := NullWriter().jinit_NullWriter_0()
    }

    initFields_NullWriter() {
    }

    jinit_NullWriter_0() {
        this.jinit_Writer_0()
        this.initFields_NullWriter()
        return this
    }
    write_1_int(l_c) {
    }
    write_3_charA_int_int(l_cbuf, l_off, l_len) {
    }
    write_1_String(l_str) {
    }
    write_3_String_int_int(l_str, l_off, l_len) {
    }
    flush_0() {
    }
    close_0() {
    }
    write_1_charA(a1) {
        return JR.superCall(Writer, this, "write_1_charA", "write_1", a1)
    }
    write_1(a1) {
        if (JR.isInt(a1))
            return this.write_1_int(a1)
        if (JR.isStr(a1))
            return this.write_1_String(a1)
        if (JR.isArr(a1))
            return this.write_1_charA(a1)
        return this.write_1_int(a1)
    }
    write_3(a1, a2, a3) {
        if (JR.isStr(a1) && JR.isInt(a2) && JR.isInt(a3))
            return this.write_3_String_int_int(a1, a2, a3)
        if (JR.isArr(a1) && JR.isInt(a2) && JR.isInt(a3))
            return this.write_3_charA_int_int(a1, a2, a3)
        return this.write_3_String_int_int(a1, a2, a3)
    }
}


