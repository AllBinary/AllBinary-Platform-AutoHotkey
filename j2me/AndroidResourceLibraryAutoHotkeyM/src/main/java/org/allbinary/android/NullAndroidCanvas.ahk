; Generated Code Do Not Modify
; package org.allbinary.android

class NullAndroidCanvas extends JObject {
    static f_NULL_CANVAS := JNull
    static f_NULL_MEDIA_PLAYER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullAndroidCanvas")
            return
        NullAndroidCanvas.f_NULL_CANVAS := Canvas().jinit_Canvas_0()
        NullAndroidCanvas.f_NULL_MEDIA_PLAYER := MediaPlayer().jinit_MediaPlayer_0()
    }

    initFields_NullAndroidCanvas() {
    }

    jinit_NullAndroidCanvas_0() {
        this.jinit_JObject_0()
        this.initFields_NullAndroidCanvas()
        return this
    }
}


