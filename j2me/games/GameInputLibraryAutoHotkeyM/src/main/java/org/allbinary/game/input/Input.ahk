; Generated Code Do Not Modify
; package org.allbinary.game.input

class Input extends JObject {
    f_id := 0
    f_name := JNull

    initFields_Input() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_Input_2(l_id, l_name) {
        this.jinit_JObject_0()
        this.initFields_Input()
        this.setId_1(l_id)
        this.setName_1(l_name)
        return this
    }
    getId_0() {
        return this.f_id
    }
    setId_1(l_key) {
        this.f_id := l_key
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_keyName) {
        this.f_name := l_keyName
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Name: ")
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(" Id: ")
        l_stringBuffer.appendint_1(this.getId_0())
        return l_stringBuffer.toString_0()
    }
}


