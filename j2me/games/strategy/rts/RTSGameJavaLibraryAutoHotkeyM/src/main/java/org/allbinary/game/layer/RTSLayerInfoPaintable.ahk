; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerInfoPaintable extends InitUpdatePaintable {
    f_initUpdatePaintable := JNull

    initFields_RTSLayerInfoPaintable() {
        this.f_initUpdatePaintable := NullInitUpdatePaintable.getInstance_0()
    }
    jinit_RTSLayerInfoPaintable_0() {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_RTSLayerInfoPaintable()
        return this
    }
    update_0() {
        this.f_initUpdatePaintable.update_0()
    }
    paint_1(l_graphics) {
        this.f_initUpdatePaintable.paint_1(l_graphics)
    }
    updateRTSLayerInfoInit_1(l_hudPaintable) {
        this.f_initUpdatePaintable := l_hudPaintable
    }
    updateRTSLayerInfoSelection_1(l_hudPaintable) {
        l_hudPaintable.updateSelectionInfo_0()
        this.f_initUpdatePaintable := l_hudPaintable
    }
}


