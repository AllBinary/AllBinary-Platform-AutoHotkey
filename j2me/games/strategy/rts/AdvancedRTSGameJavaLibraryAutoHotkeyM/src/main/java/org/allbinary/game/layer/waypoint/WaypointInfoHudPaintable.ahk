; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointInfoHudPaintable extends SelectionHudPaintable {
    f_keyvalueDrawString := JNull
    f_rtsLayerP := JNull
    f_textLine2Y := 0

    initFields_WaypointInfoHudPaintable() {
        this.f_rtsLayerP := NullPathFindingLayer.f_NULL_PATH_FINDING_LAYER
    }
    jinit_WaypointInfoHudPaintable_0() {
        this.jinit_SelectionHudPaintable_0()
        this.initFields_WaypointInfoHudPaintable()
        this.f_keyvalueDrawString := KeyValueDrawString().jinit_KeyValueDrawString_2("Owner: ", this.f_textX)
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_font := l_graphics.getFont_0()
        this.f_textLine2Y := ((this.f_y + l_font.getHeight_0()))
    }
    updateSelectionInfo_0() {
        l_rtsLayer := this.f_rtsLayerP
        this.setName_1(l_rtsLayer.getName_0())
        this.setAnimationInterface_1(l_rtsLayer.getVerticleBuildAnimationInterface_0())
        this.f_keyvalueDrawString.update_1(l_rtsLayer.getParentLayer_0().getName_0())
    }
    setRtsLayer_1(l_rtsLayer) {
        this.f_rtsLayerP := l_rtsLayer
    }
    getRtsLayer_0() {
        return this.f_rtsLayerP
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_keyvalueDrawString.paint_2(l_graphics, this.f_textLine2Y)
        this.getAnimationInterface_0().paintXY_3(l_graphics, this.f_imageX, this.f_y)
    }
}


