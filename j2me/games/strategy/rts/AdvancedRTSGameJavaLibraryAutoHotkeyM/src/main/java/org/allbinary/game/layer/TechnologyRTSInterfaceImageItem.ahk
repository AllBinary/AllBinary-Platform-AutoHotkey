; Generated Code Do Not Modify
; package org.allbinary.game.layer

class TechnologyRTSInterfaceImageItem extends ABCustomImageItem {
    static jinterfaces := " UpdateMyFontInterface "
    f_rtsInterface := JNull
    f_primitiveLongUtil := JNull
    f_LEVEL := JNull
    f_COST := JNull
    f_DOLLAR := JNull
    f_myFontProcessor := JNull
    f_costString := JNull
    f_costLength := 0
    f_levelString := JNull
    f_levelLength := 0
    f_adjustedCostLabelY := 0
    f_adjustedCostX := 0
    f_adjustedCostY := 0
    f_adjustedLevelX := 0
    f_adjustedLevelY := 0

    initFields_TechnologyRTSInterfaceImageItem() {
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(10000)
        this.f_LEVEL := "Level"
        this.f_COST := "Cost"
        this.f_DOLLAR := "$"
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_costString := CharArrayFactory.getInstance_0().getZeroCharArray_0()
        this.f_levelString := CharArrayFactory.getInstance_0().getZeroCharArray_0()
    }
    jinit_TechnologyRTSInterfaceImageItem_6(l_label, l_img, l_layout, l_altText, l_basicColor, l_rtsInterface) {
        this.jinit_ABCustomImageItem_6(l_label, l_img, l_layout, l_altText, l_basicColor, 0)
        this.initFields_TechnologyRTSInterfaceImageItem()
        this.f_rtsInterface := l_rtsInterface
        this.update_0()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_fontHeight := l_font.getHeight_0()
        l_imageHeight := 0
        l_image := this.getImage_0()
        if ((!JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            l_imageHeight := l_image.getHeight_0()
        }
        this.f_adjustedCostLabelY := (((-(this.f_yOffset)) + l_imageHeight) - (JR.i32(3 * l_fontHeight)))
        this.f_adjustedCostY := (((-(this.f_yOffset)) + l_imageHeight) - (JR.i32(2 * l_fontHeight)))
        this.f_adjustedCostX := JR.i32(2 + (JR.i32(this.f_DOLLAR.length_0() * (JR.i32(l_fontHeight - 1)))))
        this.f_adjustedLevelY := (((-(this.f_yOffset)) + l_imageHeight) - l_fontHeight)
        this.f_adjustedLevelX := JR.i32(2 + (JR.i32(this.f_LEVEL.length_0() * (JR.i32(l_fontHeight - 1)))))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    getRtsInterface_0() {
        return this.f_rtsInterface
    }
    update_0() {
        this.f_costString := this.f_primitiveLongUtil.getCharArray_1(this.getRtsInterface_0().getUpgradeCost_0())
        this.f_levelString := this.f_primitiveLongUtil.getCharArray_1(this.getRtsInterface_0().getLevel_0())
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        super.paintXY_3(l_graphics, l_x, l_y)
        l_xa := JR.i32(l_x + 2)
        l_graphics.drawString_4(this.f_COST, l_xa, JR.i32(l_y + this.f_adjustedCostLabelY), 0)
        l_graphics.drawString_4(this.f_DOLLAR, l_xa, JR.i32(l_y + this.f_adjustedCostY), 0)
        l_graphics.drawChars_6(this.f_costString, 0, this.f_costLength, JR.i32(l_x + this.f_adjustedCostX), JR.i32(l_y + this.f_adjustedCostY), 0)
        l_graphics.drawString_4(this.f_LEVEL, l_xa, JR.i32(l_y + this.f_adjustedLevelY), 0)
        l_graphics.drawChars_6(this.f_levelString, 0, this.f_levelLength, JR.i32(l_x + this.f_adjustedLevelX), JR.i32(l_y + this.f_adjustedLevelY), 0)
    }
}


