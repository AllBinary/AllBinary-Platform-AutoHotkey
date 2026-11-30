; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class MediaTypeData extends JObject {
    f_RESIZABLE_MEDIA := JNull
    f_NOT_RESIZABLE_MEDIA := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaTypeData")
            return
        MediaTypeData.f_instance := MediaTypeData().jinit_MediaTypeData_0()
    }

    initFields_MediaTypeData() {
        this.f_RESIZABLE_MEDIA := "RESIZABLE_MEDIA"
        this.f_NOT_RESIZABLE_MEDIA := "NOT_RESIZABLE_MEDIA"
    }
    static getInstance_0() {
        return MediaTypeData.f_instance
    }
    jinit_MediaTypeData_0() {
        this.jinit_JObject_0()
        this.initFields_MediaTypeData()
        return this
    }
}


