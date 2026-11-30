; Generated Code Do Not Modify
; package org.allbinary.game.input

class PCKeyFactory extends JObject {
    f_keyEventWrapper := JNull
    f_UNKNOWN := JNull
    f_ENTER := JNull
    f__A := JNull
    f__B := JNull
    f__C := JNull
    f__D := JNull
    f__E := JNull
    f__F := JNull
    f__G := JNull
    f__H := JNull
    f__I := JNull
    f__J := JNull
    f__K := JNull
    f__L := JNull
    f__M := JNull
    f__N := JNull
    f__O := JNull
    f__P := JNull
    f__Q := JNull
    f__R := JNull
    f__S := JNull
    f__T := JNull
    f__U := JNull
    f__V := JNull
    f__W := JNull
    f__X := JNull
    f__Y := JNull
    f__Z := JNull
    f_a := JNull
    f_b := JNull
    f_c := JNull
    f_d := JNull
    f_e := JNull
    f_f := JNull
    f_g := JNull
    f_h := JNull
    f_i := JNull
    f_j := JNull
    f_k := JNull
    f_l := JNull
    f_m := JNull
    f_n := JNull
    f_o := JNull
    f_p := JNull
    f_q := JNull
    f_r := JNull
    f_s := JNull
    f_t := JNull
    f_u := JNull
    f_v := JNull
    f_w := JNull
    f_x := JNull
    f_y := JNull
    f_z := JNull
    f_ZERO := JNull
    f_ONE := JNull
    f_TWO := JNull
    f_THREE := JNull
    f_FOUR := JNull
    f_FIVE := JNull
    f_SIX := JNull
    f_SEVEN := JNull
    f_EIGHT := JNull
    f_NINE := JNull
    f_DPAD_UP := JNull
    f_DPAD_DOWN := JNull
    f_DPAD_LEFT := JNull
    f_DPAD_RIGHT := JNull
    f_DPAD_UP2 := JNull
    f_DPAD_DOWN2 := JNull
    f_DPAD_LEFT2 := JNull
    f_DPAD_RIGHT2 := JNull
    f_COMMA := JNull
    f_SPACE := JNull
    f_DEL := JNull
    f_STAR := JNull
    f_QUESTION := JNull
    f_PERIOD := JNull
    f_ESCAPE := JNull
    f_BACK_SPACE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "PCKeyFactory")
            return
        PCKeyFactory.f_SINGLETON := PCKeyFactory().jinit_PCKeyFactory_0()
    }

    initFields_PCKeyFactory() {
        this.f_keyEventWrapper := ABKeyEventWrapper.getInstance_0()
        this.f_UNKNOWN := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_UNDEFINED, "UNKNOWN")
        this.f_ENTER := PCGameKey().jinit_PCGameKey_2(5, "Enter")
        this.f__A := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_A, "A")
        this.f__B := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_B, "B")
        this.f__C := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_C, "C")
        this.f__D := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_D, "D")
        this.f__E := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_E, "E")
        this.f__F := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_F, "F")
        this.f__G := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_G, "G")
        this.f__H := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_H, "H")
        this.f__I := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_I, "I")
        this.f__J := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_J, "J")
        this.f__K := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_K, "K")
        this.f__L := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_L, "L")
        this.f__M := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_M, "M")
        this.f__N := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_N, "N")
        this.f__O := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_O, "O")
        this.f__P := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_P, "P")
        this.f__Q := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_Q, "Q")
        this.f__R := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_R, "R")
        this.f__S := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_S, "S")
        this.f__T := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_T, "T")
        this.f__U := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_U, "U")
        this.f__V := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_V, "V")
        this.f__W := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_W, "W")
        this.f__X := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_X, "X")
        this.f__Y := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_Y, "Y")
        this.f__Z := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_Z, "Z")
        this.f_a := PCGameKey().jinit_PCGameKey_2(97, "a")
        this.f_b := PCGameKey().jinit_PCGameKey_2(98, "b")
        this.f_c := PCGameKey().jinit_PCGameKey_2(99, "c")
        this.f_d := PCGameKey().jinit_PCGameKey_2(100, "d")
        this.f_e := PCGameKey().jinit_PCGameKey_2(101, "e")
        this.f_f := PCGameKey().jinit_PCGameKey_2(102, "f")
        this.f_g := PCGameKey().jinit_PCGameKey_2(103, "g")
        this.f_h := PCGameKey().jinit_PCGameKey_2(104, "h")
        this.f_i := PCGameKey().jinit_PCGameKey_2(105, "i")
        this.f_j := PCGameKey().jinit_PCGameKey_2(106, "j")
        this.f_k := PCGameKey().jinit_PCGameKey_2(107, "k")
        this.f_l := PCGameKey().jinit_PCGameKey_2(108, "l")
        this.f_m := PCGameKey().jinit_PCGameKey_2(109, "m")
        this.f_n := PCGameKey().jinit_PCGameKey_2(110, "n")
        this.f_o := PCGameKey().jinit_PCGameKey_2(111, "o")
        this.f_p := PCGameKey().jinit_PCGameKey_2(112, "p")
        this.f_q := PCGameKey().jinit_PCGameKey_2(113, "q")
        this.f_r := PCGameKey().jinit_PCGameKey_2(114, "r")
        this.f_s := PCGameKey().jinit_PCGameKey_2(115, "s")
        this.f_t := PCGameKey().jinit_PCGameKey_2(116, "t")
        this.f_u := PCGameKey().jinit_PCGameKey_2(117, "u")
        this.f_v := PCGameKey().jinit_PCGameKey_2(118, "v")
        this.f_w := PCGameKey().jinit_PCGameKey_2(119, "w")
        this.f_x := PCGameKey().jinit_PCGameKey_2(120, PositionStrings.getInstance_0().f_X)
        this.f_y := PCGameKey().jinit_PCGameKey_2(121, PositionStrings.getInstance_0().f_Y)
        this.f_z := PCGameKey().jinit_PCGameKey_2(122, "z")
        this.f_ZERO := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_0, CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_ONE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_1, CommonPhoneStrings.getInstance_0().f_ONE)
        this.f_TWO := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_2, CommonPhoneStrings.getInstance_0().f_TWO)
        this.f_THREE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_3, CommonPhoneStrings.getInstance_0().f_THREE)
        this.f_FOUR := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_4, CommonPhoneStrings.getInstance_0().f_FOUR)
        this.f_FIVE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_5, CommonPhoneStrings.getInstance_0().f_FIVE)
        this.f_SIX := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_6, CommonPhoneStrings.getInstance_0().f_SIX)
        this.f_SEVEN := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_7, CommonPhoneStrings.getInstance_0().f_SEVEN)
        this.f_EIGHT := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_8, CommonPhoneStrings.getInstance_0().f_EIGHT)
        this.f_NINE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_9, CommonPhoneStrings.getInstance_0().f_NINE)
        this.f_DPAD_UP := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_UP, CommonPhoneStrings.getInstance_0().f_UP)
        this.f_DPAD_DOWN := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_DOWN, CommonPhoneStrings.getInstance_0().f_DOWN)
        this.f_DPAD_LEFT := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_LEFT, CommonPhoneStrings.getInstance_0().f_LEFT)
        this.f_DPAD_RIGHT := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_RIGHT, CommonPhoneStrings.getInstance_0().f_RIGHT)
        this.f_DPAD_UP2 := this.f_DPAD_UP
        this.f_DPAD_DOWN2 := this.f_DPAD_DOWN
        this.f_DPAD_LEFT2 := this.f_DPAD_LEFT
        this.f_DPAD_RIGHT2 := this.f_DPAD_RIGHT
        this.f_COMMA := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_COMMA, "COMMA")
        this.f_SPACE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_SPACE, "SPACE")
        this.f_DEL := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_DELETE, "DEL")
        this.f_STAR := PCGameKey().jinit_PCGameKey_2(42, CommonPhoneStrings.getInstance_0().f_STAR)
        this.f_QUESTION := PCGameKey().jinit_PCGameKey_2(47, "?")
        this.f_PERIOD := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_PERIOD, CommonSeps.getInstance_0().f_PERIOD)
        this.f_ESCAPE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_ESCAPE, "Esc")
        this.f_BACK_SPACE := PCGameKey().jinit_PCGameKey_2(this.f_keyEventWrapper.f_VK_BACK_SPACE, "Backspace")
    }

    jinit_PCKeyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PCKeyFactory()
        return this
    }
    static getInstance_0() {
        return PCKeyFactory.f_SINGLETON
    }
    isSubmission_1(l_input) {
        if ((JR.eq(l_input, this.f_ENTER))) {
            return true
        }
        return false
    }
    isDelete_1(l_input) {
        if ((JR.eq(l_input, this.f_DEL))) {
            return true
        }
        return false
    }
    isBackSpace_1(l_input) {
        if ((JR.eq(l_input, this.f_BACK_SPACE))) {
            return true
        }
        return false
    }
    isUp_1(l_input) {
        if (((JR.eq(l_input, this.f_DPAD_UP)) || (JR.eq(l_input, this.f_DPAD_UP2)))) {
            return true
        }
        return false
    }
    isDown_1(l_input) {
        if (((JR.eq(l_input, this.f_DPAD_DOWN)) || (JR.eq(l_input, this.f_DPAD_DOWN2)))) {
            return true
        }
        return false
    }
    isLeft_1(l_input) {
        if (((JR.eq(l_input, this.f_DPAD_LEFT)) || (JR.eq(l_input, this.f_DPAD_LEFT2)))) {
            return true
        }
        return false
    }
    isRight_1(l_input) {
        if (((JR.eq(l_input, this.f_DPAD_RIGHT)) || (JR.eq(l_input, this.f_DPAD_RIGHT2)))) {
            return true
        }
        return false
    }
    isEnter_1(l_input) {
        if ((JR.eq(l_input, this.f_ENTER))) {
            return true
        }
        return false
    }
}


