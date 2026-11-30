; Generated Code Do Not Modify
; package org.allbinary.game

class GameMode extends JObject {
    f_name := JNull
    static f_NONE := JNull
    static f_SERVER := JNull
    static f_CLIENT := JNull

    static __New() {
        if (this.Prototype.__Class != "GameMode")
            return
        GameMode.f_NONE := GameMode().jinit_GameMode_1(StringUtil.getInstance_0().f_NULL_STRING)
        GameMode.f_SERVER := GameMode().jinit_GameMode_1("Server")
        GameMode.f_CLIENT := GameMode().jinit_GameMode_1("Client")
    }

    initFields_GameMode() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_GameMode_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_GameMode()
        this.setName_1(l_name)
        return this
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
    toString_0() {
        return this.getName_0()
    }
}


