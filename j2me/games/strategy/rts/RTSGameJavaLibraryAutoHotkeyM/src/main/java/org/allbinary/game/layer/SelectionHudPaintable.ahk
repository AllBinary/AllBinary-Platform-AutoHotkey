; Generated Code Do Not Modify
; package org.allbinary.game.layer

class SelectionHudPaintable extends InitUpdatePaintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_y := 0
    f_primitiveLongUtil := JNull
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_x := 0
    f_textX := 0
    f_imageX := 0
    f_basicColor := JNull
    f_color := 0
    f_width := 0
    f_height := 0
    f_name := JNull
    f_animationInterface := JNull
    f_backgroundColor := 0

    initFields_SelectionHudPaintable() {
        this.f_y := JR.i32(CommonButtons.getInstance_0().f_STANDARD_BUTTON_SIZE + 17)
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_basicColor := BasicColorFactory.getInstance_0().f_BLACK
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        this.f_backgroundColor := BasicColorFactory.getInstance_0().f_GREY.intValue_0()
    }
    jinit_SelectionHudPaintable_0() {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_SelectionHudPaintable()
        this.update_0()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(10000)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_commonButtons := CommonButtons.getInstance_0()
        l_font := l_graphics.getFont_0()
        this.setHeight_1((l_commonButtons.f_STANDARD_BUTTON_SIZE + l_font.getHeight_0()))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    update_0() {
        l_commonButtons := CommonButtons.getInstance_0()
        l_touchButtonLocationHelper := TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0()
        l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_x := JR.i32(l_commonButtons.f_STANDARD_BUTTON_SIZE + l_touchButtonLocationHelper.getColumnsRemainderHalf_0())
        this.f_textX := JR.i32(this.getX_0() + 4)
        this.f_width := JR.i32(l_displayInfoSingleton.getLastWidth_0() - JR.i32(this.getX_0() * 2))
        this.f_imageX := JR.i32(JR.i32(this.getWidth_0() + l_touchButtonLocationHelper.getColumnsRemainderHalf_0()) - 10)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    updateSelectionInfo_0() {
    }
    updateInfo_0() {
    }
    getPrimitiveLongUtil_0() {
        return this.f_primitiveLongUtil
    }
    setAnimationInterface_1(l_animationInterface) {
        this.f_animationInterface := l_animationInterface
    }
    getAnimationInterface_0() {
        return this.f_animationInterface
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
        this.setColor_1(l_basicColor.intValue_0())
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setColor_1(l_color) {
        this.f_color := l_color
    }
    getColor_0() {
        return this.f_color
    }
    getWidth_0() {
        return this.f_width
    }
    setHeight_1(l_height) {
        this.f_height := l_height
    }
    getHeight_0() {
        return this.f_height
    }
    getX_0() {
        return this.f_x
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.setColor_1(this.f_backgroundColor)
        l_graphics.drawRect_4(this.getX_0(), this.f_y, this.getWidth_0(), this.getHeight_0())
        l_graphics.setColor_1(this.getColor_0())
        l_graphics.drawString_4(this.getName_0(), this.f_textX, this.f_y, 0)
    }
}


