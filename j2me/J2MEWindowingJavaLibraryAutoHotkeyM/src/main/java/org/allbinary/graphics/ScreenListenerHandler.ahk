; Generated Code Do Not Modify
; package org.allbinary.graphics

class ScreenListenerHandler extends JObject {
    f_screenListenerInterface := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenListenerHandler")
            return
        ScreenListenerHandler.f_instance := ScreenListenerHandler().jinit_ScreenListenerHandler_0()
    }

    initFields_ScreenListenerHandler() {
        this.f_screenListenerInterface := ScreenEmptyListener().jinit_ScreenEmptyListener_0()
    }

    jinit_ScreenListenerHandler_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenListenerHandler()
        return this
    }
    static getInstance_0() {
        return ScreenListenerHandler.f_instance
    }
    setListener_1(l_screenListenerInterface) {
        this.f_screenListenerInterface := l_screenListenerInterface
    }
    fireWithState_1(l_isFullScreen) {
        this.f_screenListenerInterface.onFullScreen_1(l_isFullScreen)
    }
    fire_0() {
        this.f_screenListenerInterface.onFullScreenDisplay_0()
    }
}


