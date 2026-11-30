; Generated Code Do Not Modify
; package org.allbinary.game.layer.geological.resources

class GeologicalResourceInfoHudPaintable extends WaypointInfoHudPaintable {
    f_keyvalueDrawString := JNull
    f_fontHeight := 0
    static f_RESOURCES := "Resources: "

    initFields_GeologicalResourceInfoHudPaintable() {
        this.f_fontHeight := 0
    }
    jinit_GeologicalResourceInfoHudPaintable_0() {
        this.jinit_WaypointInfoHudPaintable_0()
        this.initFields_GeologicalResourceInfoHudPaintable()
        this.f_keyvalueDrawString := KeyValueDrawCharArray().jinit_KeyValueDrawCharArray_2(GeologicalResourceInfoHudPaintable.f_RESOURCES, this.f_textX)
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := (JR.i32(2 * l_font.getHeight_0()))
    }
    updateSelectionInfo_0() {
        super.updateSelectionInfo_0()
        l_rtsLayer := this.f_rtsLayerP
        l_list := l_rtsLayer.f_geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
        l_total := 0
        l_index := l_list.size_0()
        while ((((--l_index) >= 0))) {
            l_geographicMapCellPosition := l_list.get_1(l_index)
            l_total := JR.i32(l_total + l_geographicMapCellPosition.getGeologicalResource_0().getTotal_0())
        }
        this.f_keyvalueDrawString.update_2(this.getPrimitiveLongUtil_0().getCharArray_1(l_total), this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0())
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_keyvalueDrawString.paint_2(l_graphics, ((this.f_y + this.f_fontHeight)))
    }
}


