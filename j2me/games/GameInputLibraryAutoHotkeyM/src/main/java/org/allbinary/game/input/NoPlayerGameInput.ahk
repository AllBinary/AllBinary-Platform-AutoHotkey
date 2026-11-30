; Generated Code Do Not Modify
; package org.allbinary.game.input

class NoPlayerGameInput extends PlayerGameInput {
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoPlayerGameInput")
            return
        NoPlayerGameInput.f_SINGLETON := NoPlayerGameInput().jinit_NoPlayerGameInput_0()
    }

    initFields_NoPlayerGameInput() {
    }
    static getInstance_0() {
        return NoPlayerGameInput.f_SINGLETON
    }
    jinit_NoPlayerGameInput_0() {
        this.jinit_PlayerGameInput_3(BasicArrayListD().jinit_BasicArrayListD_0(), BasicArrayListD().jinit_BasicArrayListD_0(), JR.i32(-(1)))
        this.initFields_NoPlayerGameInput()
        return this
    }
    onDownGameKeyEvent_1(l_gameKeyEvent) {
    }
    onUpGameKeyEvent_1(l_gameKeyEvent) {
    }
}


