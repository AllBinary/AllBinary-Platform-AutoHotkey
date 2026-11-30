; Generated Code Do Not Modify
; package org.allbinary.game.layer

class UpgradableRTSLayerHudPaintable extends SelectionHudPaintable {
    f_PERCENT := JNull
    f_rtsLayer := JNull
    f_costY := 0
    f_costY1 := 0
    f_percentCompleteX2 := 0
    f_rtsLayerCompositePaintableLateInit := JNull
    f_charHeight := 0
    f_charWidth := 0
    f_percentComplete := 0
    f_percentCompleteX := 0
    f_percentCompleteArray := JNull
    f_currentTotalDigits := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UpgradableRTSLayerHudPaintable")
            return
        UpgradableRTSLayerHudPaintable.f_instance := UpgradableRTSLayerHudPaintable().jinit_UpgradableRTSLayerHudPaintable_0()
    }

    initFields_UpgradableRTSLayerHudPaintable() {
        this.f_PERCENT := "%"
        this.f_rtsLayer := CollidableDestroyableDamageableLayer.getNullInstance_0()
        this.f_percentCompleteArray := CharArrayFactory.getInstance_0().getZeroCharArray_0()
    }
    static getInstance_0() {
        return UpgradableRTSLayerHudPaintable.f_instance
    }
    jinit_UpgradableRTSLayerHudPaintable_0() {
        this.jinit_SelectionHudPaintable_0()
        this.initFields_UpgradableRTSLayerHudPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_font := l_graphics.getFont_0()
        this.f_charHeight := l_font.getHeight_0()
        this.f_charWidth := MyFontProcessor.defaultCharWidth_1(l_font)
    }
    update_0() {
        super.update_0()
        l_commonButtons := CommonButtons.getInstance_0()
        this.f_costY := ((this.f_y + l_commonButtons.f_STANDARD_BUTTON_SIZE))
        this.f_costY1 := (((this.f_y + l_commonButtons.f_STANDARD_BUTTON_SIZE) - this.f_charHeight))
        this.f_percentCompleteX2 := ((this.f_imageX + l_commonButtons.f_STANDARD_BUTTON_SIZE) - this.f_charWidth)
        l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        if ((l_displayInfoSingleton.getLastWidth_0() > 320)) {
            this.f_rtsLayerCompositePaintableLateInit := UpgradableWideRTSLayerPaintable().jinit_UpgradableWideRTSLayerPaintable_1(this)
        } else {
            this.f_rtsLayerCompositePaintableLateInit := RTSLayerCompositePaintable().jinit_RTSLayerCompositePaintable_1(this)
        }
    }
    updateSelectionInfo_0() {
        l_rtsLayer := this.getRtsLayer_0()
        this.f_rtsLayerCompositePaintableLateInit.update_1(l_rtsLayer)
        this.setAnimationInterface_1(l_rtsLayer.getVerticleBuildAnimationInterface_0())
        this.setName_1(l_rtsLayer.getName_0())
    }
    updateInfo_0() {
        l_rtsLayer := this.getRtsLayer_0()
        this.f_percentComplete := l_rtsLayer.getPercentComplete_0()
        if ((this.f_percentComplete < 10)) {
            this.f_percentCompleteX := 32
        } else if ((this.f_percentComplete < 100)) {
            this.f_percentCompleteX := 24
        } else {
            this.f_percentCompleteX := 16
        }
        this.f_percentCompleteArray := this.getPrimitiveLongUtil_0().getCharArray_1(this.f_percentComplete)
        this.f_currentTotalDigits := this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0()
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_rtsLayerCompositePaintableLateInit.paint_1(l_graphics)
        l_graphics.drawChars_6(this.f_percentCompleteArray, 0, this.f_currentTotalDigits, (this.f_imageX + this.f_percentCompleteX), this.f_costY, 0)
        l_graphics.drawString_4(this.f_PERCENT, this.f_percentCompleteX2, this.f_costY, 0)
        this.getAnimationInterface_0().paintXY_3(l_graphics, this.f_imageX, this.f_y)
    }
    setRtsLayer_1(l_rtsLayer) {
        this.f_rtsLayer := l_rtsLayer
    }
    getRtsLayer_0() {
        return this.f_rtsLayer
    }
}


