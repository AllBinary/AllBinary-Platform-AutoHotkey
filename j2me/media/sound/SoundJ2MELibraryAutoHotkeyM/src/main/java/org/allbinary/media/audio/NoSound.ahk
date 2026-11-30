; Generated Code Do Not Modify
; package org.allbinary.media.audio

class NoSound extends Sound {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NoSound")
            return
        NoSound.f_instance := NoSound().jinit_NoSound_0()
    }

    initFields_NoSound() {
    }
    static getInstance_0() {
        return NoSound.f_instance
    }
    jinit_NoSound_0() {
        this.jinit_Sound_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        this.initFields_NoSound()
        this.setPlayerP_1(NoPlayer.f_NO_PLAYER)
        return this
    }
}


