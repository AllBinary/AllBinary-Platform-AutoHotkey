; Generated Code Do Not Modify
; package org.allbinary.graphics

class ScreenCaptureFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenCaptureFactory")
            return
        ScreenCaptureFactory.f_instance := ScreenCaptureNoneFactory.getInstance_0()
    }

    initFields_ScreenCaptureFactory() {
    }

    jinit_ScreenCaptureFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenCaptureFactory()
        return this
    }
    static getInstance_0() {
        return ScreenCaptureFactory.f_instance
    }
}


