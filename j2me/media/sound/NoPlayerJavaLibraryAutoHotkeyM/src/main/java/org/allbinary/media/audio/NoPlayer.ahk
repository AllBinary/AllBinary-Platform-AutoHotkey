; Generated Code Do Not Modify
; package org.allbinary.media.audio

class NoPlayer extends BasicPlayer {
    static f_NO_PLAYER := JNull

    static __New() {
        if (this.Prototype.__Class != "NoPlayer")
            return
        NoPlayer.f_NO_PLAYER := NoPlayer().jinit_NoPlayer_0()
    }

    initFields_NoPlayer() {
    }
    jinit_NoPlayer_0() {
        this.jinit_BasicPlayer_0()
        this.initFields_NoPlayer()
        return this
    }
    close_0() {
    }
    getContentType_0() {
        return StringUtil.getInstance_0().f_NULL_STRING
    }
    getControl_1(l_controlType) {
        return NullControl().jinit_NullControl_0()
    }
    getControls_0() {
        return JR.newArray(0, JNull)
    }
}


