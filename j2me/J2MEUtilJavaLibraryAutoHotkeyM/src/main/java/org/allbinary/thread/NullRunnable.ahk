; Generated Code Do Not Modify
; package org.allbinary.thread

class NullRunnable extends ARunnable {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRunnable")
            return
        NullRunnable.f_instance := NullRunnable().jinit_NullRunnable_0()
    }

    initFields_NullRunnable() {
    }
    static getInstance_0() {
        return NullRunnable.f_instance
    }
    jinit_NullRunnable_0() {
        this.jinit_ARunnable_0()
        this.initFields_NullRunnable()
        return this
    }
}


