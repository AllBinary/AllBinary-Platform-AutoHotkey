; Generated Code Do Not Modify
; package org.allbinary.media.audio

class ErrorSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "ErrorSound")
            return
        ErrorSound.f_soundInterface := ErrorSound().jinit_ErrorSound_0()
    }

    initFields_ErrorSound() {
    }
    jinit_ErrorSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/error.wav")
        this.initFields_ErrorSound()
        return this
    }
    static getInstance_0() {
        return ErrorSound.f_soundInterface
    }
}


