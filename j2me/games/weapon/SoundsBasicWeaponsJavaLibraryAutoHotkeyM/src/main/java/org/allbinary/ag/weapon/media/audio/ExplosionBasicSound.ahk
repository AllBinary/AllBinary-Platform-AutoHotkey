; Generated Code Do Not Modify
; package org.allbinary.ag.weapon.media.audio

class ExplosionBasicSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ExplosionBasicSound")
            return
        ExplosionBasicSound.f_soundInterface := ExplosionBasicSound().jinit_ExplosionBasicSound_0()
    }

    initFields_ExplosionBasicSound() {
    }
    jinit_ExplosionBasicSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/explosion.wav")
        this.initFields_ExplosionBasicSound()
        return this
    }
    static getInstance_0() {
        return ExplosionBasicSound.f_soundInterface
    }
}


