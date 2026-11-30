; Generated Code Do Not Modify
; package org.allbinary.game.layer.item

class RTSLayerTextAnimation extends Animation {
    static jinterfaces := " UpdateMyFontInterface "
    f_image := JNull
    f_text := JNull
    f_myFontProcessor := JNull
    f_fontHeight := 0

    initFields_RTSLayerTextAnimation() {
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_fontHeight := 0
    }
    jinit_RTSLayerTextAnimation_2(l_text, l_image) {
        this.jinit_Animation_0()
        this.initFields_RTSLayerTextAnimation()
        this.f_text := l_text
        this.f_image := l_image
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        super.paintXY_3(l_graphics, l_x, l_y)
        l_adjustedCostY := JR.i32(this.f_image.getHeight_0() - this.f_fontHeight)
        l_graphics.drawString_4(this.f_text, l_x, JR.i32(l_y + l_adjustedCostY), 0)
    }
}


