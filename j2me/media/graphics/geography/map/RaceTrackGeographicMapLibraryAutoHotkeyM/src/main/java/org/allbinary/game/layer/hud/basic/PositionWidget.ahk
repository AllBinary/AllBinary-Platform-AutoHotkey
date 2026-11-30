; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.basic

class PositionWidget extends BasicHud {
    f_position := 0
    f_positionString := JNull

    initFields_PositionWidget() {
        this.f_positionString := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_PositionWidget_4(l_position, l_location, l_direction, l_basicColor) {
        this.jinit_BasicHud_4(l_location, l_direction, 2, l_basicColor)
        this.initFields_PositionWidget()
        this.f_updateMaxHeight := 10
        this.f_updateMaxWidth := 40
        return this
    }
    get_0() {
        return this.f_position
    }
    set_1(l_position) {
        this.f_position := l_position
        this.f_positionString := PositionWidget.toString_1(this.get_0())
    }
    paint_1(l_graphics) {
        super.paintString_2(l_graphics, this.f_positionString)
    }
    static toString_1(l_position) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(JInteger.toString_1(l_position))
        if ((l_position == 1)) {
            l_stringBuffer.append_1("st")
        } else if ((l_position == 2)) {
            l_stringBuffer.append_1("nd")
        } else if ((l_position == 3)) {
            l_stringBuffer.append_1("rd")
        } else {
            l_stringBuffer.append_1("th")
        }
        return l_stringBuffer.toString_0()
    }
}


