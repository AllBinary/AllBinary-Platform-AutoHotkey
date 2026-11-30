; Generated Code Do Not Modify
; package org.allbinary.game.layer

class RTSLayerHudPaintable extends SelectionHudPaintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_weaponProperties := JNull
    f_rtsLayer := JNull
    f_costY := 0
    f_costY1 := 0
    f_fontHeight := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RTSLayerHudPaintable")
            return
        RTSLayerHudPaintable.f_instance := RTSLayerHudPaintable().jinit_RTSLayerHudPaintable_0()
    }

    initFields_RTSLayerHudPaintable() {
        this.f_weaponProperties := StringUtil.getInstance_0().getArrayInstance_0()
        this.f_rtsLayer := CollidableDestroyableDamageableLayer.getNullInstance_0()
    }
    static getInstance_0() {
        return RTSLayerHudPaintable.f_instance
    }
    jinit_RTSLayerHudPaintable_0() {
        this.jinit_SelectionHudPaintable_0()
        this.initFields_RTSLayerHudPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_costY1 := ((this.f_y + (JR.i32((JR.i32(this.f_weaponProperties.Length + 1)) * this.f_fontHeight))))
        if ((!AndroidUtil.isAndroid_0())) {
            this.f_costY := this.f_costY1
        } else {
            this.f_costY := ((this.f_y + (JR.i32((JR.i32(this.f_weaponProperties.Length + 2)) * this.f_fontHeight))))
        }
    }
    updateSelectionInfo_0() {
        this.setName_1(this.getRtsLayer_0().getName_0())
        l_partInterface := this.getRtsLayer_0().getPartInterfaceArray_0()[1]
        this.f_weaponProperties := l_partInterface.getWeaponProperties_0().toStringArray_0()
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        l_size := this.f_weaponProperties.Length
        l_index := 0
        jforN77866 := true
        while ((jforN77866 ? (jforN77866 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphics.drawString_4(this.f_weaponProperties[l_index + 1], this.f_textX, (this.f_y + (JR.i32((JR.i32(l_index + 1)) * this.f_fontHeight))), 0)
        }
    }
    setRtsLayer_1(l_rtsLayer) {
        this.f_rtsLayer := l_rtsLayer
    }
    getRtsLayer_0() {
        return this.f_rtsLayer
    }
}


