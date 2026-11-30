; Generated Code Do Not Modify
; package org.allbinary.thread

class NullABRunnable extends ABRunnable {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullABRunnable")
            return
        NullABRunnable.f_instance := NullABRunnable().jinit_NullABRunnable_0()
    }

    initFields_NullABRunnable() {
    }

    jinit_NullABRunnable_0() {
        this.jinit_ABRunnable_0()
        this.initFields_NullABRunnable()
        return this
    }
    static getInstance_0() {
        return NullABRunnable.f_instance
    }
    isRunning_0() {
        return false
    }
}


