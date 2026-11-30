; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AttackSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "AttackSound")
            return
        AttackSound.f_soundInterface := AttackSound().jinit_AttackSound_0()
    }

    initFields_AttackSound() {
    }
    jinit_AttackSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/attack.wav")
        this.initFields_AttackSound()
        return this
    }
    static getInstance_0() {
        return AttackSound.f_soundInterface
    }
}


