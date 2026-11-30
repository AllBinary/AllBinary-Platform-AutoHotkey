; Generated Code Do Not Modify
; package org.allbinary.media.audio

class PlayerStateUtil extends JObject {
    f_commonStrings := JNull
    f_UNREALIZED := JNull
    f_REALIZED := JNull
    f_PREFETCHED := JNull
    f_STARTED := JNull
    f_CLOSED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlayerStateUtil")
            return
        PlayerStateUtil.f_instance := PlayerStateUtil().jinit_PlayerStateUtil_0()
    }

    initFields_PlayerStateUtil() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_UNREALIZED := "UNREALIZED"
        this.f_REALIZED := "REALIZED"
        this.f_PREFETCHED := "PREFETCHED"
        this.f_STARTED := "STARTED"
        this.f_CLOSED := "CLOSED"
    }

    jinit_PlayerStateUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PlayerStateUtil()
        return this
    }
    static getInstance_0() {
        return PlayerStateUtil.f_instance
    }
    convert_1(l_state) {
        if ((JR.eq(l_state, Player.f_UNREALIZED))) {
            return this.f_UNREALIZED
        } else if ((JR.eq(l_state, Player.f_REALIZED))) {
            return this.f_REALIZED
        } else if ((JR.eq(l_state, Player.f_PREFETCHED))) {
            return this.f_PREFETCHED
        } else if ((JR.eq(l_state, Player.f_STARTED))) {
            return this.f_STARTED
        } else if ((JR.eq(l_state, Player.f_CLOSED))) {
            return this.f_CLOSED
        }
        return this.f_commonStrings.f_UNKNOWN
    }
}


