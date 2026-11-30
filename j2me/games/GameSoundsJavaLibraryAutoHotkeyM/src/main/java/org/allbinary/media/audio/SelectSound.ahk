; Generated Code Do Not Modify
; package org.allbinary.media.audio

class SelectSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "SelectSound")
            return
        SelectSound.f_soundInterface := SelectSound().jinit_SelectSound_0()
    }

    initFields_SelectSound() {
    }
    jinit_SelectSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/select.wav")
        this.initFields_SelectSound()
        return this
    }
    static getInstance_0() {
        return SelectSound.f_soundInterface
    }
}


