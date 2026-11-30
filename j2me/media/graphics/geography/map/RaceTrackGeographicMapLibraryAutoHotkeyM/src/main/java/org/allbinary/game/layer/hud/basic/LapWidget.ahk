; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.basic

class LapWidget extends BasicHud {
    f_LAP_STR := JNull
    f_OF_STR := JNull
    f_string := JNull

    initFields_LapWidget() {
        this.f_LAP_STR := "Lap "
        this.f_OF_STR := " of "
        this.f_string := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_LapWidget_3(l_location, l_direction, l_basicColor) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, l_basicColor)
        this.initFields_LapWidget()
        this.f_updateMaxHeight := 15
        this.f_updateMaxWidth := 40
        return this
    }
    update_1(l_lapInfo) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(this.f_LAP_STR)
        l_stringBuffer.appendint_1(l_lapInfo.getCurrentLap_0())
        l_stringBuffer.append_1(this.f_OF_STR)
        l_stringBuffer.appendint_1(l_lapInfo.getTotalLaps_0())
        this.f_string := l_stringBuffer.toString_0()
    }
    paint_1(l_graphics) {
        super.paintString_2(l_graphics, this.f_string)
    }
}


