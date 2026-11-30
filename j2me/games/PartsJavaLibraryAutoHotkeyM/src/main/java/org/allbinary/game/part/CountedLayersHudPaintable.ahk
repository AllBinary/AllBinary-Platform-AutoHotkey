; Generated Code Do Not Modify
; package org.allbinary.game.part

class CountedLayersHudPaintable extends JObject {
    static jinterfaces := " PaintableInterface UpdateMyFontInterface "
    f_displayInfoSingleton := JNull
    f_partInterfaceArray := JNull
    f_countedTotalStringColor := 0
    f_countedPartsBorder := 0
    f_startIndex := 0
    f_dropSize := 0
    f_myFontProcessor := JNull
    f_height := 0
    static f_XXStringWidth := 0

    initFields_CountedLayersHudPaintable() {
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
    }
    jinit_CountedLayersHudPaintable_5(l_partInterfaceArray, l_dropSize, l_startIndex, l_countedTotalStringColor, l_countedPartsBorder) {
        this.jinit_JObject_0()
        this.initFields_CountedLayersHudPaintable()
        this.f_partInterfaceArray := l_partInterfaceArray
        this.f_startIndex := l_startIndex
        this.f_countedTotalStringColor := l_countedTotalStringColor
        this.f_countedPartsBorder := l_countedPartsBorder
        this.f_dropSize := l_dropSize
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_height := l_font.getHeight_0()
        if ((this.f_dropSize > l_font.getHeight_0())) {
            this.f_height := this.f_dropSize
        }
        if ((CountedLayersHudPaintable.f_XXStringWidth == 0)) {
            l_XXString := "XX"
            CountedLayersHudPaintable.f_XXStringWidth := l_font.stringWidth_1(l_XXString)
        }
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_lastWidth := this.f_displayInfoSingleton.getLastWidth_0()
        l_widthEdge := JR.i32(l_lastWidth - this.f_dropSize)
        l_size := this.f_partInterfaceArray.Length
        l_count := 0
        l_y := 0
        l_countedLayerInterfaceFactory := JNull
        l_pickedUpLayerInterfaceFactoryInterface := JNull
        l_layerInterface := JNull
        l_charArray := JNull
        l_index := this.f_startIndex
        jforN73076 := true
        while ((jforN73076 ? (jforN73076 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_countedLayerInterfaceFactory := this.f_partInterfaceArray[l_index + 1]
            if ((l_countedLayerInterfaceFactory.getTotal_0() > 0)) {
                l_pickedUpLayerInterfaceFactoryInterface := l_countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0()
                l_layerInterface := l_pickedUpLayerInterfaceFactoryInterface.getIconLayer_0()
                l_y := JR.i32(40 + (JR.i32(l_count * this.f_height)))
                l_layerInterface.setPosition_3(l_widthEdge, l_y, l_layerInterface.getZP_0())
                l_layerInterface.paint_1(l_graphics)
                l_graphics.setColor_1(this.f_countedTotalStringColor)
                l_countedLayerInterfaceFactory.paint_1(l_graphics)
                l_charArray := l_countedLayerInterfaceFactory.getTotalString_0()
                l_graphics.drawChars_6(l_charArray, 0, l_charArray.Length, JR.i32(l_widthEdge - l_countedLayerInterfaceFactory.getXOffset_0()), l_y, 0)
                l_count++
            }
        }
        if ((l_count > 0)) {
            l_graphics.setColor_1(this.f_countedPartsBorder)
            l_graphics.drawRect_4(JR.i32(l_lastWidth - (JR.i32(CountedLayersHudPaintable.f_XXStringWidth + this.f_dropSize))), 40, JR.i32(CountedLayersHudPaintable.f_XXStringWidth + this.f_dropSize), JR.i32((JR.i32(l_count * this.f_height)) + 3))
        }
    }
    paintThreed_1(l_graphics) {
    }
}


