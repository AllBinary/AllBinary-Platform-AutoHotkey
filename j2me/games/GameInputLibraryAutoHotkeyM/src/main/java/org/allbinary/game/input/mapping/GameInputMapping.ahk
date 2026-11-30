; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping

class GameInputMapping extends JObject {
    f_name := JNull
    f_gameKey := JNull

    initFields_GameInputMapping() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_gameKey := GameKey.f_NULL_GAME_KEY
    }
    jinit_GameInputMapping_2(l_name, l_gameKey) {
        this.jinit_JObject_0()
        this.initFields_GameInputMapping()
        this.setName_1(l_name)
        this.setGameKey_1(l_gameKey)
        return this
    }
    setGameKey_1(l_gameKey) {
        this.f_gameKey := l_gameKey
    }
    getGameKey_0() {
        return this.f_gameKey
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
}


