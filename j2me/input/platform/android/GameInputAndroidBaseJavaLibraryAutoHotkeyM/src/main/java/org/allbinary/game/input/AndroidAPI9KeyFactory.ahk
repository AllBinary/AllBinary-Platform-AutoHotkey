; Generated Code Do Not Modify
; package org.allbinary.game.input

class AndroidAPI9KeyFactory extends AndroidKeyFactory {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidAPI9KeyFactory")
            return
        AndroidAPI9KeyFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_AndroidAPI9KeyFactory() {
    }
    static getInstance_0() {
        if ((JR.eq(AndroidAPI9KeyFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            AndroidAPI9KeyFactory.f_instance := AndroidAPI9KeyFactory().jinit_AndroidAPI9KeyFactory_0()
        }
        return AndroidAPI9KeyFactory.f_instance
    }
    jinit_AndroidAPI9KeyFactory_0() {
        this.jinit_AndroidKeyFactory_0()
        this.initFields_AndroidAPI9KeyFactory()
        this.f_KEYCODE_BUTTON_L1 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_L1, "BUTTON L1")
        this.f_KEYCODE_BUTTON_R1 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_R1, "BUTTON R1")
        this.f_KEYCODE_BUTTON_THUMBR := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_THUMBR, "BUTTON THUMBR")
        this.f_KEYCODE_BUTTON_THUMBL := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_THUMBL, "BUTTON THUMBL")
        this.f_KEYCODE_BUTTON_START := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_START, "BUTTON START")
        this.f_KEYCODE_BUTTON_MODE := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_MODE, "BUTTON MODE")
        this.f_KEYCODE_BUTTON_B := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_B, "BUTTON B")
        this.f_KEYCODE_BUTTON_A := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_A, "BUTTON A")
        this.f_KEYCODE_BUTTON_X := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_X, "BUTTON X")
        this.f_KEYCODE_BUTTON_Y := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_Y, "BUTTON Y")
        this.f_KEYCODE_BUTTON_L2 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_L2, "BUTTON L2")
        this.f_KEYCODE_BUTTON_R2 := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_R2, "BUTTON R2")
        this.f_KEYCODE_BUTTON_SELECT := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_SELECT, "BUTTON SELECT")
        this.f_KEYCODE_BUTTON_C := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_C, "BUTTON C")
        this.f_KEYCODE_BUTTON_Z := AndroidGameKey().jinit_AndroidGameKey_2(KeyEvent.f_KEYCODE_BUTTON_Z, "BUTTON Z")
        return this
    }
}


