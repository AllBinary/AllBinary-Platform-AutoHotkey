; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScreenInfo extends JObject {
    f_SMALL_WIDTH := 0
    f_SMALL_HEIGHT := 0
    f_MEDIUM_WIDTH := 0
    f_MEDIUM_HEIGHT := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScreenInfo")
            return
        ScreenInfo.f_instance := ScreenInfo().jinit_ScreenInfo_0()
    }

    initFields_ScreenInfo() {
        this.f_SMALL_WIDTH := 320
        this.f_SMALL_HEIGHT := 240
        this.f_MEDIUM_WIDTH := 800
        this.f_MEDIUM_HEIGHT := 600
    }

    jinit_ScreenInfo_0() {
        this.jinit_JObject_0()
        this.initFields_ScreenInfo()
        return this
    }
    static getInstance_0() {
        return ScreenInfo.f_instance
    }
}


