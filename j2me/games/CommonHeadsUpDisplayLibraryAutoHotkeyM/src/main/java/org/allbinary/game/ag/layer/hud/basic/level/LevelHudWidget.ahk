; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.level

class LevelHudWidget extends BasicHud {
    static jinterfaces := " PaintableInterface "
    f_level := 0
    f_maxlevel := 0
    f_levelString := JNull
    f_levelNumberCharArray := JNull
    f_levelNumberTotalDigits := 0
    f_offset := 0
    f_primitiveLongUtil := JNull

    initFields_LevelHudWidget() {
        this.f_levelNumberCharArray := NullUtil.getInstance_0().f_NULL_CHAR_ARRAY
    }
    static createHud_3(l_maxlevel, l_location, l_direction) {
        return LevelHudWidget().jinit_LevelHudWidget_3(l_maxlevel, l_location, l_direction)
    }
    jinit_LevelHudWidget_3(l_maxlevel, l_location, l_direction) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, BasicColorFactory.getInstance_0().f_GREY)
        this.initFields_LevelHudWidget()
        this.f_primitiveLongUtil := PrimitiveLongUtil.createPowerOfTen_1(1000)
        l_LEVEL := "Lv "
        this.f_levelString := l_LEVEL.toCharArray_0()
        this.f_maxlevel := l_maxlevel
        this.f_level := l_maxlevel
        this.update_0()
        this.f_updateMaxHeight := 14
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_updateMaxWidth := JR.i32(l_font.getSize_0() * 4)
        this.f_offset := JR.i32(l_font.charsWidth_3(this.f_levelString, 0, this.f_levelString.Length) + l_font.getSize_0())
        super.updateMeasurement_1(l_graphics)
    }
    update_0() {
        this.f_levelNumberCharArray := this.f_primitiveLongUtil.getCharArray_1(this.f_level)
        this.f_levelNumberTotalDigits := this.f_primitiveLongUtil.getCurrentTotalDigits_0()
    }
    setLevel_1(l_level) {
        this.f_level := l_level
        this.update_0()
    }
    nextLevel_0() {
        this.f_level++
        this.update_0()
    }
    previousLevel_0() {
        this.f_level--
        if ((this.f_level < 0)) {
            this.f_level := 0
        }
        this.update_0()
    }
    isComplete_0() {
        if ((this.f_level <= this.f_maxlevel)) {
            return false
        } else {
            return true
        }
    }
    paint_1(l_graphics) {
        super.paintDX_8(l_graphics, this.f_levelString, 0, this.f_levelString.Length, this.f_levelNumberCharArray, 0, this.f_levelNumberTotalDigits, this.f_offset)
    }
    paintThreed_1(l_graphics) {
    }
}


