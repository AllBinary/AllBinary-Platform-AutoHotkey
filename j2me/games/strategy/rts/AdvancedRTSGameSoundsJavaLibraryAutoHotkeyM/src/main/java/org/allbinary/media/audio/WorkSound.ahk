; Generated Code Do Not Modify
; package org.allbinary.media.audio

class WorkSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "WorkSound")
            return
        WorkSound.f_soundInterface := WorkSound().jinit_WorkSound_0()
    }

    initFields_WorkSound() {
    }
    jinit_WorkSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/work.wav")
        this.initFields_WorkSound()
        return this
    }
    static getInstance_0() {
        return WorkSound.f_soundInterface
    }
}


