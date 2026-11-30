; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class CanvasUtil extends JObject {

    initFields_CanvasUtil() {
    }
    jinit_CanvasUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CanvasUtil()
        return this
    }
    static getKeyName_1(l_key) {
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        if ((JR.eq(l_key, Canvas.f_UP))) {
            return l_commonPhoneStrings.f_UP
        } else if ((JR.eq(l_key, Canvas.f_DOWN))) {
            return l_commonPhoneStrings.f_DOWN
        } else if ((JR.eq(l_key, Canvas.f_RIGHT))) {
            return l_commonPhoneStrings.f_RIGHT
        } else if ((JR.eq(l_key, Canvas.f_LEFT))) {
            return l_commonPhoneStrings.f_LEFT
        } else if ((JR.eq(l_key, Canvas.f_FIRE))) {
            return l_commonPhoneStrings.f_FIRE
        }
        return "UNKNOWN KEY"
    }
}


