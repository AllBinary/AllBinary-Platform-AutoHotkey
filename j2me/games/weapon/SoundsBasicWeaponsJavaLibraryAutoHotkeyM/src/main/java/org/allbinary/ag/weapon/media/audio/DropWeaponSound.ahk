; Generated Code Do Not Modify
; package org.allbinary.ag.weapon.media.audio

class DropWeaponSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "DropWeaponSound")
            return
        DropWeaponSound.f_soundInterface := DropWeaponSound().jinit_DropWeaponSound_0()
    }

    initFields_DropWeaponSound() {
    }
    jinit_DropWeaponSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/mine.wav")
        this.initFields_DropWeaponSound()
        return this
    }
    static getInstance_0() {
        return DropWeaponSound.f_soundInterface
    }
}


