; Generated Code Do Not Modify
; package org.allbinary.input.event

class VirtualKeyboardEventHandler extends BasicEventHandler {
    f_SHOW_EVENT := JNull
    f_HIDE_EVENT := JNull
    static f_gameKeyEventHandler := JNull

    static __New() {
        if (this.Prototype.__Class != "VirtualKeyboardEventHandler")
            return
        VirtualKeyboardEventHandler.f_gameKeyEventHandler := VirtualKeyboardEventHandler().jinit_VirtualKeyboardEventHandler_0()
    }

    initFields_VirtualKeyboardEventHandler() {
        this.f_SHOW_EVENT := VirtualKeyboardEvent().jinit_VirtualKeyboardEvent_1(BooleanFactory.getInstance_0().f_TRUE)
        this.f_HIDE_EVENT := VirtualKeyboardEvent().jinit_VirtualKeyboardEvent_1(BooleanFactory.getInstance_0().f_FALSE)
    }
    jinit_VirtualKeyboardEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_VirtualKeyboardEventHandler()
        return this
    }
    static getInstance_0() {
        return VirtualKeyboardEventHandler.f_gameKeyEventHandler
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_virtualKeyboardEventListenerInterface := l_eventListenerInterface
        l_virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent_1(l_eventObject)
    }
    open_0() {
        try {
            JThread.sleep_1(120)
            this.fireEvent_1(this.f_SHOW_EVENT)
        } catch Any as jcaughtN69203e {
            jcaughtN69203 := JR.caught(jcaughtN69203e)
            if (JR.instanceOf(jcaughtN69203, "Exception")) {
                l_e := jcaughtN69203
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "open", l_e)
            } else {
                throw jcaughtN69203
            }
        }
    }
    close_0() {
        try {
            JThread.sleep_1(120)
            this.fireEvent_1(this.f_HIDE_EVENT)
        } catch Any as jcaughtN69387e {
            jcaughtN69387 := JR.caught(jcaughtN69387e)
            if (JR.instanceOf(jcaughtN69387, "Exception")) {
                l_e := jcaughtN69387
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CLOSE, l_e)
            } else {
                throw jcaughtN69387
            }
        }
    }
}


