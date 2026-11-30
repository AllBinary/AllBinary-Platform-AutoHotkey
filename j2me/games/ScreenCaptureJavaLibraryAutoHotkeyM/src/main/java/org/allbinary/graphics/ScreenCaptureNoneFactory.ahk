; Generated Code Do Not Modify
; package org.allbinary.graphics

class ScreenCaptureNoneFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenCaptureNoneFactory")
            return
        ScreenCaptureNoneFactory.f_instance := ScreenCapture().jinit_ScreenCapture_0()
    }

    initFields_ScreenCaptureNoneFactory() {
    }

    jinit_ScreenCaptureNoneFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenCaptureNoneFactory()
        return this
    }
    static getInstance_0() {
        return ScreenCaptureNoneFactory.f_instance
    }
}


