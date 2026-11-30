; Generated Code Do Not Modify
; package org.allbinary.media.audio

class FireworksSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "FireworksSound")
            return
        FireworksSound.f_soundInterface := FireworksSound().jinit_FireworksSound_0()
    }

    initFields_FireworksSound() {
    }
    jinit_FireworksSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/fireworks.wav")
        this.initFields_FireworksSound()
        return this
    }
    static getInstance_0() {
        return FireworksSound.f_soundInterface
    }
}


