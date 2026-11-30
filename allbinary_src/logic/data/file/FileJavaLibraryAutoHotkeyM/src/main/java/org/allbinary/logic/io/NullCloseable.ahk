; Generated Code Do Not Modify
; package org.allbinary.logic.io

class NullCloseable extends JObject {
    static jinterfaces := " Closeable "
    static f_NULL_CLOSEABLE := JNull

    static __New() {
        if (this.Prototype.__Class != "NullCloseable")
            return
        NullCloseable.f_NULL_CLOSEABLE := NullCloseable().jinit_NullCloseable_0()
    }

    initFields_NullCloseable() {
    }

    jinit_NullCloseable_0() {
        this.jinit_JObject_0()
        this.initFields_NullCloseable()
        return this
    }
    close_0() {
    }
}


