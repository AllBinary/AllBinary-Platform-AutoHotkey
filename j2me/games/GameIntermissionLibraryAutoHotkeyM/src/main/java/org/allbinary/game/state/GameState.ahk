; Generated Code Do Not Modify
; package org.allbinary.game.state

class GameState extends JObject {
    f_name := JNull

    initFields_GameState() {
    }
    jinit_GameState_2(l_name, l_state) {
        this.jinit_JObject_0()
        this.initFields_GameState()
        this.f_name := l_name
        return this
    }
    toString_0() {
        return this.f_name
    }
}


