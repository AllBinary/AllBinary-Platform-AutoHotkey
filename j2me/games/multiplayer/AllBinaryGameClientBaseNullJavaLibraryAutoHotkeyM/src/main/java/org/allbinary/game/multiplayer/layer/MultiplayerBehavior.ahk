; Generated Code Do Not Modify
; package org.allbinary.game.multiplayer.layer

class MultiplayerBehavior extends JObject {
    static f_NULL_MULTIPLAYER_BEHAVIOR := JNull

    static __New() {
        if (this.Prototype.__Class != "MultiplayerBehavior")
            return
        MultiplayerBehavior.f_NULL_MULTIPLAYER_BEHAVIOR := MultiplayerBehavior().jinit_MultiplayerBehavior_1(StringUtil.getInstance_0().f_EMPTY_STRING)
    }

    initFields_MultiplayerBehavior() {
    }
    jinit_MultiplayerBehavior_1(l_username) {
        this.jinit_JObject_0()
        this.initFields_MultiplayerBehavior()
        return this
    }
    startTick_0() {
    }
    endTick_0() {
    }
    getApproximateElapsed_0() {
        return 0
    }
}


