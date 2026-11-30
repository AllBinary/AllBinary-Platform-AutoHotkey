; Generated Code Do Not Modify
; package org.allbinary.game.multiplayer.layer

class RemoteInfo extends JObject {
    static f_NEW_PLAYER_ID := 0
    static f_REMOTE_INFO := JNull

    static __New() {
        if (this.Prototype.__Class != "RemoteInfo")
            return
        RemoteInfo.f_REMOTE_INFO := RemoteInfo().jinit_RemoteInfo_4(StringUtil.getInstance_0().f_EMPTY_STRING, JR.i32(-(1)), JR.i32(-(1)), RemoteInfo.f_NEW_PLAYER_ID)
    }

    initFields_RemoteInfo() {
    }
    jinit_RemoteInfo_4(l_username, l_actorSessionId, l_playerInputId, l_id) {
        this.jinit_JObject_0()
        this.initFields_RemoteInfo()
        return this
    }
}


