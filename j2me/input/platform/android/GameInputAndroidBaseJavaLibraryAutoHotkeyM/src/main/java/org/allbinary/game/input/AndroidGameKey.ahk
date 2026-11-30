; Generated Code Do Not Modify
; package org.allbinary.game.input

class AndroidGameKey extends Input {

    initFields_AndroidGameKey() {
    }
    jinit_AndroidGameKey_2(l_keyCode, l_name) {
        this.jinit_Input_2(l_keyCode, l_name)
        this.initFields_AndroidGameKey()
        l_inputFactory := InputFactory.getInstance_0()
        l_inputFactory.f_inputIntegerArray[this.getId_0() + 1] := this
        return this
    }
    toString_0() {
        return ("AndroidGameKey: " . super.toString_0())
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


