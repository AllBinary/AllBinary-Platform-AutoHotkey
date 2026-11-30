; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameKey extends Input {
    static f_NULL_GAME_KEY := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKey")
            return
        GameKey.f_NULL_GAME_KEY := GameKey().jinit_GameKey_2(JR.i32(-(1)), StringUtil.getInstance_0().f_NULL_STRING)
    }

    initFields_GameKey() {
    }
    jinit_GameKey_2(l_key, l_name) {
        this.jinit_Input_2(l_key, l_name)
        this.initFields_GameKey()
        return this
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("GameKey ").append_1(super.toString_0()).toString_0()
    }
}


