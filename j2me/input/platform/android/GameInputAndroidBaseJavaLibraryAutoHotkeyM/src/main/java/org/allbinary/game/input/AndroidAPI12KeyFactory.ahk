; Generated Code Do Not Modify
; package org.allbinary.game.input

class AndroidAPI12KeyFactory extends AndroidAPI9KeyFactory {
    static f_instance12 := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidAPI12KeyFactory")
            return
        AndroidAPI12KeyFactory.f_instance12 := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_AndroidAPI12KeyFactory() {
    }
    static getAPI12Instance_0() {
        if ((JR.eq(AndroidAPI12KeyFactory.f_instance12, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AndroidAPI12KeyFactory.f_instance12 := AndroidAPI12KeyFactory().jinit_AndroidAPI12KeyFactory_0()
        }
        return AndroidAPI12KeyFactory.f_instance12
    }
    jinit_AndroidAPI12KeyFactory_0() {
        this.jinit_AndroidAPI9KeyFactory_0()
        this.initFields_AndroidAPI12KeyFactory()
        this.f_KEYCODE_BUTTON_1 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_1, "BUTTON 1")
        this.f_KEYCODE_BUTTON_10 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_10, "BUTTON 10")
        this.f_KEYCODE_BUTTON_11 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_11, "BUTTON 11")
        this.f_KEYCODE_BUTTON_12 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_12, "BUTTON 12")
        this.f_KEYCODE_BUTTON_13 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_13, "BUTTON 13")
        this.f_KEYCODE_BUTTON_14 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_14, "BUTTON 14")
        this.f_KEYCODE_BUTTON_15 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_15, "BUTTON 15")
        this.f_KEYCODE_BUTTON_16 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_16, "BUTTON 16")
        this.f_KEYCODE_BUTTON_2 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_2, "BUTTON 2")
        this.f_KEYCODE_BUTTON_3 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_3, "BUTTON 3")
        this.f_KEYCODE_BUTTON_4 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_4, "BUTTON 4")
        this.f_KEYCODE_BUTTON_5 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_5, "BUTTON 5")
        this.f_KEYCODE_BUTTON_6 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_6, "BUTTON 6")
        this.f_KEYCODE_BUTTON_7 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_7, "BUTTON 7")
        this.f_KEYCODE_BUTTON_8 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_8, "BUTTON 8")
        this.f_KEYCODE_BUTTON_9 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_9, "BUTTON 9")
        return this
    }
}


