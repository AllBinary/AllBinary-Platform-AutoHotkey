; Generated Code Do Not Modify
; package org.allbinary.android.input.api3

class VirtualKeyboardAPI3 extends VirtualKeyboard {
    static jinterfaces := " VirtualKeyboardEventListenerInterface "
    f_virtualKeyboard := false
    f_activity := JNull
    f_showVirtualKeyboardRunnable := JNull
    f_hideVirtualKeyboardRunnable := JNull
    static f_MAX_API := 0
    static f_MIN_API := 3

    static __New() {
        if (this.Prototype.__Class != "VirtualKeyboardAPI3")
            return
        VirtualKeyboardAPI3.f_MAX_API := JInteger.f_MAX_VALUE
    }

    initFields_VirtualKeyboardAPI3() {
    }
    jinit_VirtualKeyboardAPI3_1(l_activity) {
        this.jinit_VirtualKeyboard_0()
        this.initFields_VirtualKeyboardAPI3()
        this.f_activity := l_activity
        this.f_showVirtualKeyboardRunnable := ShowVirtualKeyboardRunnable().jinit_ShowVirtualKeyboardRunnable_1(this.f_activity)
        this.f_hideVirtualKeyboardRunnable := HideVirtualKeyboardRunnable().jinit_HideVirtualKeyboardRunnable_1(this.f_activity)
        l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler.getInstance_0()
        l_virtualKeyboardEventHandler.removeAllListeners_0()
        l_virtualKeyboardEventHandler.addListenerInterface_1(this)
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onVirtualKeyboardEvent_1(l_virtualKeyboardEvent) {
        l_isShow := l_virtualKeyboardEvent.getSource_0()
        if (l_isShow.booleanValue_0()) {
            this.showVirtualKeyboard_0()
        } else {
            this.hideVirtualKeyboard_0()
        }
    }
    forceHide_0() {
        this.hideVirtualKeyboard_0()
    }
    hide_0() {
        if (this.f_virtualKeyboard) {
            this.forceHide_0()
        }
    }
    showVirtualKeyboard_0() {
        this.f_activity.runOnUiThread_1(this.f_showVirtualKeyboardRunnable)
        this.f_virtualKeyboard := true
    }
    hideVirtualKeyboard_0() {
        this.f_activity.runOnUiThread_1(this.f_hideVirtualKeyboardRunnable)
        this.f_virtualKeyboard := false
    }
}


