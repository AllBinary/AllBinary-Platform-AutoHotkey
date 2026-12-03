; Generated Code Do Not Modify
; package org.allbinary.logic.io

class NullOutputStream extends OutputStream {
    static f_NULL_OUTPUT_STREAM := JNull

    static __New() {
        if (this.Prototype.__Class != "NullOutputStream")
            return
        NullOutputStream.f_NULL_OUTPUT_STREAM := NullOutputStream().jinit_NullOutputStream_0()
    }

    initFields_NullOutputStream() {
    }

    jinit_NullOutputStream_0() {
        this.jinit_OutputStream_0()
        this.initFields_NullOutputStream()
        return this
    }
    write_1_int(l_b) {
    }
    write_3(l_b, l_off, l_len) {
    }
    close_0() {
    }
    write_1_byteA(a1) {
        return JR.superCall(OutputStream, this, "write_1_byteA", "write_1", a1)
    }
    write_1(a1) {
        if (JR.isInt(a1))
            return this.write_1_int(a1)
        if (JR.isArr(a1))
            return this.write_1_byteA(a1)
        return this.write_1_int(a1)
    }
}


