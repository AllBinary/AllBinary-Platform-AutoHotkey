; Generated Code Do Not Modify
; package org.allbinary.media.audio

class UpgradeSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "UpgradeSound")
            return
        UpgradeSound.f_soundInterface := UpgradeSound().jinit_UpgradeSound_0()
    }

    initFields_UpgradeSound() {
    }
    jinit_UpgradeSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/upgrade.wav")
        this.initFields_UpgradeSound()
        return this
    }
    static getInstance_0() {
        return UpgradeSound.f_soundInterface
    }
}


