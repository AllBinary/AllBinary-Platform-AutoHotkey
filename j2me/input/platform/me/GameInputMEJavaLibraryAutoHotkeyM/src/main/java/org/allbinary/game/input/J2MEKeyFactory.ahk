; Generated Code Do Not Modify
; package org.allbinary.game.input

class J2MEKeyFactory extends JObject {
    f_gameKeyFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "J2MEKeyFactory")
            return
        J2MEKeyFactory.f_instance := J2MEKeyFactory().jinit_J2MEKeyFactory_0()
    }

    initFields_J2MEKeyFactory() {
        this.f_gameKeyFactory := GameKeyFactory.getInstance_0()
    }
    static getInstance_0() {
        return J2MEKeyFactory.f_instance
    }
    jinit_J2MEKeyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_J2MEKeyFactory()
        return this
    }
    init_0() {
        l_gameKeyArray := [this.f_gameKeyFactory.f_DOWN, this.f_gameKeyFactory.f_FIRE, this.f_gameKeyFactory.f_GAME_A, this.f_gameKeyFactory.f_GAME_B, this.f_gameKeyFactory.f_GAME_C, this.f_gameKeyFactory.f_GAME_D, this.f_gameKeyFactory.f_KEY_NUM0, this.f_gameKeyFactory.f_KEY_NUM1, this.f_gameKeyFactory.f_KEY_NUM2, this.f_gameKeyFactory.f_KEY_NUM3, this.f_gameKeyFactory.f_KEY_NUM4, this.f_gameKeyFactory.f_KEY_NUM5, this.f_gameKeyFactory.f_KEY_NUM6, this.f_gameKeyFactory.f_KEY_NUM7, this.f_gameKeyFactory.f_KEY_NUM8, this.f_gameKeyFactory.f_KEY_NUM9, this.f_gameKeyFactory.f_KEY_POUND, this.f_gameKeyFactory.f_KEY_STAR, this.f_gameKeyFactory.f_LEFT, this.f_gameKeyFactory.f_LEVEL_DOWN, this.f_gameKeyFactory.f_LEVEL_UP, this.f_gameKeyFactory.f_NONE, this.f_gameKeyFactory.f_RIGHT, this.f_gameKeyFactory.f_UP]
        l_inputFactory := InputFactory.getInstance_0()
        l_index := l_gameKeyArray.Length
        while ((((--l_index) >= 0))) {
            l_inputFactory.add_2(l_gameKeyArray[l_index + 1].getId_0(), l_gameKeyArray[l_index + 1])
        }
    }
    isSubmission_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_FIRE))) {
            return true
        }
        return false
    }
    isDelete_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_GAME_D))) {
            return true
        }
        return false
    }
    isBackSpace_1(l_input) {
        return false
    }
    isUp_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_UP))) {
            return true
        }
        return false
    }
    isDown_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_DOWN))) {
            return true
        }
        return false
    }
    isLeft_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_LEFT))) {
            return true
        }
        return false
    }
    isRight_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_RIGHT))) {
            return true
        }
        return false
    }
    isEnter_1(l_input) {
        if ((JR.eq(l_input, this.f_gameKeyFactory.f_FIRE))) {
            return true
        }
        return false
    }
}


