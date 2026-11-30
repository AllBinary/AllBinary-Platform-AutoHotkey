; Generated Code Do Not Modify
; package org.allbinary.media.audio

class GameBeginSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "GameBeginSound")
            return
        GameBeginSound.f_soundInterface := GameBeginSound().jinit_GameBeginSound_0()
    }

    initFields_GameBeginSound() {
    }
    jinit_GameBeginSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/begin.wav")
        this.initFields_GameBeginSound()
        return this
    }
    static getInstance_0() {
        return GameBeginSound.f_soundInterface
    }
}


