; Generated Code Do Not Modify
; package org.allbinary.game.input

class PCGameKey extends Input {

    initFields_PCGameKey() {
    }
    jinit_PCGameKey_2(l_keyCode, l_name) {
        this.jinit_Input_2(l_keyCode, l_name)
        this.initFields_PCGameKey()
        l_id := this.getId_0()
        if ((l_id >= 0)) {
            InputFactory.getInstance_0().add_2(l_id, this)
        }
        return this
    }
    toString_0() {
        return ("PCGameKey: " . super.toString_0())
    }
    static getString_1(l_keyCode) {
        l_input := InputFactory.getInstance_0().getInstanceById_1(l_keyCode)
        if ((l_input != JNull)) {
            return l_input.getName_0()
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
}


