; Generated Code Do Not Modify
; package org.allbinary.game.tick

class NullTickable extends JObject {
    static jinterfaces := " TickableInterface "
    f_NAME := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullTickable")
            return
        NullTickable.f_SINGLETON := NullTickable().jinit_NullTickable_0()
    }

    initFields_NullTickable() {
        this.f_NAME := "NulLTickable"
    }

    jinit_NullTickable_0() {
        this.jinit_JObject_0()
        this.initFields_NullTickable()
        return this
    }
    static getInstance_0() {
        return NullTickable.f_SINGLETON
    }
    processTick_1(l_allBinaryLayerManager) {
    }
    getName_0() {
        return this.f_NAME
    }
}


