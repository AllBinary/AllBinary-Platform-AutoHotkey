; Generated Code Do Not Modify
; package org.allbinary.game.input

class J2MEGameKey extends Input {

    initFields_J2MEGameKey() {
    }
    jinit_J2MEGameKey_2(l_key, l_keyName) {
        this.jinit_Input_2(l_key, l_keyName)
        this.initFields_J2MEGameKey()
        l_id := this.getId_0()
        if ((l_id >= 0)) {
            l_inputFactory := InputFactory.getInstance_0()
            l_inputFactory.add_2(l_id, this)
        }
        return this
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("J2MEGameKey: ").append_1(super.toString_0()).toString_0()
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


