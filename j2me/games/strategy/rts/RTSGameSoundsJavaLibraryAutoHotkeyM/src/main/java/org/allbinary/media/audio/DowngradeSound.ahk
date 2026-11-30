; Generated Code Do Not Modify
; package org.allbinary.media.audio

class DowngradeSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "DowngradeSound")
            return
        DowngradeSound.f_soundInterface := DowngradeSound().jinit_DowngradeSound_0()
    }

    initFields_DowngradeSound() {
    }
    jinit_DowngradeSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/downgrade.wav")
        this.initFields_DowngradeSound()
        return this
    }
    static getInstance_0() {
        return DowngradeSound.f_soundInterface
    }
}


