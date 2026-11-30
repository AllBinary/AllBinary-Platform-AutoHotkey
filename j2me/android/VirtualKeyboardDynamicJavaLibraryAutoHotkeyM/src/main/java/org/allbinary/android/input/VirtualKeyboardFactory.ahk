; Generated Code Do Not Modify
; package org.allbinary.android.input

class VirtualKeyboardFactory extends JObject {
    static f_virtualKeyboard := JNull

    static __New() {
        if (this.Prototype.__Class != "VirtualKeyboardFactory")
            return
        VirtualKeyboardFactory.f_virtualKeyboard := VirtualKeyboard.f_NULL_VIRTUAL_KEYBOARD
    }

    initFields_VirtualKeyboardFactory() {
    }

    jinit_VirtualKeyboardFactory_0() {
        this.jinit_JObject_0()
        this.initFields_VirtualKeyboardFactory()
        return this
    }
    static init_1(l_activity) {
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION <= 2)) {
            VirtualKeyboardFactory.f_virtualKeyboard := VirtualKeyboardAPI1().jinit_VirtualKeyboardAPI1_1(l_activity)
        } else {
            VirtualKeyboardFactory.f_virtualKeyboard := VirtualKeyboardAPI3().jinit_VirtualKeyboardAPI3_1(l_activity)
        }
    }
    static getInstance_0() {
        return VirtualKeyboardFactory.f_virtualKeyboard
    }
}


