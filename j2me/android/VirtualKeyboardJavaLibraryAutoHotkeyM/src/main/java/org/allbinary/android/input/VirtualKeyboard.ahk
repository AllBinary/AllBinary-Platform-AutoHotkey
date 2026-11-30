; Generated Code Do Not Modify
; package org.allbinary.android.input

class VirtualKeyboard extends JObject {
    static f_NULL_VIRTUAL_KEYBOARD := JNull

    static __New() {
        if (this.Prototype.__Class != "VirtualKeyboard")
            return
        VirtualKeyboard.f_NULL_VIRTUAL_KEYBOARD := VirtualKeyboard().jinit_VirtualKeyboard_0()
    }

    initFields_VirtualKeyboard() {
    }

    jinit_VirtualKeyboard_0() {
        this.jinit_JObject_0()
        this.initFields_VirtualKeyboard()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) {
    }
    forceHide_0() {
    }
    hide_0() {
    }
}


