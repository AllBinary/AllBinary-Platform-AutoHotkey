; Generated Code Do Not Modify
; package org.allbinary.media.audio

class GameYouWinSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "GameYouWinSound")
            return
        GameYouWinSound.f_soundInterface := GameYouWinSound().jinit_GameYouWinSound_0()
    }

    initFields_GameYouWinSound() {
    }
    jinit_GameYouWinSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/youwin.wav")
        this.initFields_GameYouWinSound()
        return this
    }
    static getInstance_0() {
        return GameYouWinSound.f_soundInterface
    }
}


