; Generated Code Do Not Modify
; package org.allbinary.game

class PlayerType extends JObject {
    f_id := 0
    f_name := JNull

    initFields_PlayerType() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_PlayerType_2(l_name, l_value) {
        this.jinit_JObject_0()
        this.initFields_PlayerType()
        this.f_name := l_name
        this.f_id := l_value
        return this
    }
    getId_0() {
        return this.f_id
    }
    getName_0() {
        return this.f_name
    }
    toString_0() {
        return this.getName_0()
    }
}


