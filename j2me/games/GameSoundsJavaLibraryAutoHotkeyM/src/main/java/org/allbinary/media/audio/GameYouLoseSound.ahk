; Generated Code Do Not Modify
; package org.allbinary.media.audio

class GameYouLoseSound extends CompositeSound {
    static f_soundInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "GameYouLoseSound")
            return
        GameYouLoseSound.f_soundInterface := GameYouLoseSound().jinit_GameYouLoseSound_0()
    }

    initFields_GameYouLoseSound() {
    }
    jinit_GameYouLoseSound_0() {
        this.jinit_CompositeSound_1("resource:/wav/youlose.wav")
        this.initFields_GameYouLoseSound()
        return this
    }
    static getInstance_0() {
        return GameYouLoseSound.f_soundInterface
    }
}


