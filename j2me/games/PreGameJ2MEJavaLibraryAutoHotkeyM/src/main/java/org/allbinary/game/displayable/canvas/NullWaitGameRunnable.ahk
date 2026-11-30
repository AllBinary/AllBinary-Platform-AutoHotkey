; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class NullWaitGameRunnable extends GameRunnable {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullWaitGameRunnable")
            return
        NullWaitGameRunnable.f_instance := NullWaitGameRunnable().jinit_NullWaitGameRunnable_0()
    }

    initFields_NullWaitGameRunnable() {
    }

    jinit_NullWaitGameRunnable_0() {
        this.jinit_GameRunnable_0()
        this.initFields_NullWaitGameRunnable()
        return this
    }
    static getInstance_0() {
        return NullWaitGameRunnable.f_instance
    }
}


