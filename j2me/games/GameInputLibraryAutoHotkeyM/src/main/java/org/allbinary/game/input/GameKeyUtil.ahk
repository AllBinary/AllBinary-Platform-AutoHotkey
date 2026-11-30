; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameKeyUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyUtil")
            return
        GameKeyUtil.f_instance := GameKeyUtil().jinit_GameKeyUtil_0()
    }

    initFields_GameKeyUtil() {
    }

    jinit_GameKeyUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyUtil()
        return this
    }
    isDirectionKey_1(l_key) {
        if (((((l_key == Canvas.f_UP) || (l_key == Canvas.f_DOWN)) || (l_key == Canvas.f_LEFT)) || (l_key == Canvas.f_RIGHT))) {
            return true
        } else {
            return false
        }
    }
    static getInstance_0() {
        return GameKeyUtil.f_instance
    }
}


