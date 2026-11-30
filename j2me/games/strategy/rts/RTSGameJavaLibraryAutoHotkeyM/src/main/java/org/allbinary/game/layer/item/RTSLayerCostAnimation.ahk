; Generated Code Do Not Modify
; package org.allbinary.game.layer.item

class RTSLayerCostAnimation extends Animation {
    static jinterfaces := " TechEventListenerInterface UpdateMyFontInterface "
    f_logUtil := JNull
    f_primitiveLongUtil := JNull
    f_DOLLAR := JNull
    f_image := JNull
    f_layerInterfaceFactoryInterface := JNull
    f_myFontProcessor := JNull
    f_costString := JNull
    f_len := 0
    f_adjustedCostX := 0
    f_fontHeight := 0

    initFields_RTSLayerCostAnimation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(10000)
        this.f_DOLLAR := "$"
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_costString := NullUtil.getInstance_0().f_NULL_CHAR_ARRAY
        this.f_fontHeight := 0
    }
    jinit_RTSLayerCostAnimation_2(l_image, l_layerInterfaceFactoryInterface) {
        this.jinit_Animation_0()
        this.initFields_RTSLayerCostAnimation()
        this.f_image := l_image
        this.f_layerInterfaceFactoryInterface := l_layerInterfaceFactoryInterface
        this.update_0()
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_adjustedCostX := l_font.stringWidth_1(this.f_DOLLAR)
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    onEvent_1(l_event) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onTechEvent_1(l_event) {
        try {
            this.update_0()
        } catch Any as jcaughtN75022e {
            jcaughtN75022 := JR.caught(jcaughtN75022e)
            if (JR.instanceOf(jcaughtN75022, "Exception")) {
                l_e := jcaughtN75022
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "onTechEvent", l_e)
            } else {
                throw jcaughtN75022
            }
        }
    }
    update_0() {
        this.f_len := 0
        this.f_costString := this.f_primitiveLongUtil.getCharArray_1(this.f_layerInterfaceFactoryInterface.getCost_0())
        this.f_len := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        super.paintXY_3(l_graphics, l_x, l_y)
        l_adjustedCostY := JR.i32(this.f_image.getHeight_0() - this.f_fontHeight)
        l_xa := JR.i32(l_x + 2)
        l_graphics.drawString_4(this.f_DOLLAR, l_xa, JR.i32(l_y + l_adjustedCostY), 0)
        l_graphics.drawChars_6(this.f_costString, 0, this.f_len, JR.i32(l_x + this.f_adjustedCostX), JR.i32(l_y + l_adjustedCostY), 0)
    }
}


