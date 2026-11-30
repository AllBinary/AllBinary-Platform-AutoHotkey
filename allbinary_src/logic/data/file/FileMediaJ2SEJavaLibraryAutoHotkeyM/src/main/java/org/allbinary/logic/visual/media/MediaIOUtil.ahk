; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class MediaIOUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaIOUtil")
            return
        MediaIOUtil.f_instance := MediaIOUtil().jinit_MediaIOUtil_0()
    }

    initFields_MediaIOUtil() {
    }

    jinit_MediaIOUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MediaIOUtil()
        return this
    }
    static getInstance_0() {
        return MediaIOUtil.f_instance
    }
    getReaderFormatNames_0() {
        return ImageIO.getReaderFormatNames_0()
    }
    getWriterFormatNames_0() {
        return ImageIO.getWriterFormatNames_0()
    }
}


