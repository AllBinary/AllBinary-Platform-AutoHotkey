; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic

class NumberStringHud extends BasicHud {
    static jinterfaces := " PaintableInterface "
    f_primitiveLongUtil := JNull
    f_prependString := JNull
    f_PREPEND_STRING := JNull
    f_value := 0
    f_max := 0
    f_offset := 0
    f_valueString := JNull
    f_valueTotalDigits := 0

    initFields_NumberStringHud() {
    }
    jinit_NumberStringHud_6(l_prependString, l_max, l_location, l_direction, l_bufferZone, l_basicColor) {
        this.jinit_BasicHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
        this.initFields_NumberStringHud()
        this.f_prependString := l_prependString
        this.f_PREPEND_STRING := l_prependString.toCharArray_0()
        this.f_valueString := PrimitiveLongSingleton.getInstance_0().f_NUMBER_CHAR_ARRAYS[1]
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(JR.i32(l_max + 1))
        this.f_max := l_max
        this.f_value := 0
        if ((l_direction == 0)) {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_1(BasicHudFactory.getInstance_0().f_DIRECTION_EXCEPTION))
        }
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_offset := JR.i32(l_font.stringWidth_1(this.f_prependString) + MyFontProcessor.defaultCharWidth_1(l_font))
        super.updateMeasurement_1(l_graphics)
    }
    get_0() {
        return this.f_value
    }
    add_1(l_value) {
        this.set_1(JR.i32(this.f_value + l_value))
    }
    set_1(l_value) {
        this.f_value := l_value
        if ((this.f_value > this.f_max)) {
            this.f_value := 0
        }
        this.f_valueString := this.f_primitiveLongUtil.getCharArray_1(this.f_value)
        this.f_valueTotalDigits := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
    }
    reduce_1(l_value) {
        this.set_1(JR.i32(this.f_value - l_value))
    }
    paint_1(l_graphics) {
        super.paintDX_8(l_graphics, this.f_PREPEND_STRING, 0, this.f_PREPEND_STRING.Length, this.f_valueString, 0, this.f_valueTotalDigits, this.f_offset)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_charArray := this.f_PREPEND_STRING
        l_len := this.f_PREPEND_STRING.Length
        l_charArray2 := this.f_valueString
        l_len2 := this.f_valueTotalDigits
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.getBasicColorP_0())
        l_graphics.drawChars_6(l_charArray, 0, l_len, l_x, l_y, 0)
        l_graphics.drawChars_6(l_charArray2, 0, l_len2, JR.i32(l_x - this.f_offset), l_y, 0)
    }
    paintThreed_1(l_graphics) {
    }
}


