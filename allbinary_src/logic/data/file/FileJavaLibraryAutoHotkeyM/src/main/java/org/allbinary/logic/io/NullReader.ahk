; Generated Code Do Not Modify
; package org.allbinary.logic.io

class NullReader extends Reader {
    static f_NULL_READER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullReader")
            return
        NullReader.f_NULL_READER := NullReader().jinit_NullReader_0()
    }

    initFields_NullReader() {
    }

    jinit_NullReader_0() {
        this.jinit_Reader_0()
        this.initFields_NullReader()
        return this
    }
    read_0() {
        return JR.i32(-(1))
    }
    read_3(l_cbuf, l_off, l_len) {
        return JR.i32(-(1))
    }
    ready_0() {
        return false
    }
    skip_1(l_n) {
        return 0
    }
    close_0() {
    }
}


