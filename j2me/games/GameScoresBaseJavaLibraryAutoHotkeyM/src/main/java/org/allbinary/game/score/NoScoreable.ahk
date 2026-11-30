; Generated Code Do Not Modify
; package org.allbinary.game.score

class NoScoreable extends Scoreable {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoScoreable")
            return
        NoScoreable.f_SINGLETON := NoScoreable().jinit_NoScoreable_0()
    }

    initFields_NoScoreable() {
    }
    static getInstance_0() {
        return NoScoreable.f_SINGLETON
    }
    jinit_NoScoreable_0() {
        this.jinit_Scoreable_1(0)
        this.initFields_NoScoreable()
        return this
    }
    addPoints_1(l_points) {
    }
    removePoints_1(l_points) {
    }
}


