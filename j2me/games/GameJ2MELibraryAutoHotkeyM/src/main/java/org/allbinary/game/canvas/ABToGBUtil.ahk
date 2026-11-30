; Generated Code Do Not Modify
; package org.allbinary.game.canvas

class ABToGBUtil extends JObject {
    f_abCanvas := JNull
    f_allBinaryGameLayerManager := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ABToGBUtil")
            return
        ABToGBUtil.f_instance := ABToGBUtil().jinit_ABToGBUtil_0()
    }

    initFields_ABToGBUtil() {
        this.f_abCanvas := NullCanvas.f_NULL_CANVAS
        this.f_allBinaryGameLayerManager := AllBinaryGameLayerManager.getNullInstance_0()
    }

    jinit_ABToGBUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ABToGBUtil()
        return this
    }
    static getInstance_0() {
        return ABToGBUtil.f_instance
    }
}


