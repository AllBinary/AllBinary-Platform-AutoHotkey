; Generated Code Do Not Modify
; package org.allbinary.game.layer

class MultiSelectPaintable extends SelectionHudPaintable {
    f_rootNameList := JNull
    f_totalCharArray := JNull
    f_rootNamesString := JNull
    f_TOTAL := JNull
    f_backgroundColor := 0
    f_totalWidth := 0
    f_textLine2Y := 0

    initFields_MultiSelectPaintable() {
        this.f_rootNameList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_totalCharArray := NullUtil.getInstance_0().f_NULL_CHAR_ARRAY
        this.f_rootNamesString := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_TOTAL := "Total Selected: "
        this.f_backgroundColor := BasicColorFactory.getInstance_0().f_GREY.intValue_0()
    }
    jinit_MultiSelectPaintable_0() {
        this.jinit_SelectionHudPaintable_0()
        this.initFields_MultiSelectPaintable()
        return this
    }
    updateMeasurement_1(l_graphics) {
        super.updateMeasurement_1(l_graphics)
        l_font := l_graphics.getFont_0()
        this.f_totalWidth := l_font.stringWidth_1(this.f_TOTAL)
        this.f_textLine2Y := ((this.f_y + l_font.getHeight_0()))
    }
    update_1(l_list) {
        this.clear_0()
        l_size := l_list.size_0()
        this.f_totalCharArray := this.getPrimitiveLongUtil_0().getCharArray_1(l_size)
        l_index := JR.i32(l_list.size_0() - 1)
        jforN77810 := true
        while ((jforN77810 ? (jforN77810 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rtsLayer := l_list.get_1(l_index)
            if ((!this.f_rootNameList.contains_1(l_rtsLayer.getRootName_0()))) {
                this.f_rootNameList.add_1(l_rtsLayer.getRootName_0())
            }
        }
        l_COMMA_SEP := CommonSeps.getInstance_0().f_COMMA_SEP
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := JR.i32(this.f_rootNameList.size_0() - 1)
        jforN78167 := true
        while ((jforN78167 ? (jforN78167 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_rootName := this.f_rootNameList.get_1(l_index)
            l_stringBuffer.append_1(l_rootName)
            if ((l_index != 0)) {
                l_stringBuffer.append_1(l_COMMA_SEP)
            }
        }
        this.f_rootNamesString := l_stringBuffer.toString_0()
    }
    clear_0() {
        this.f_rootNameList.clear_0()
    }
    paint_1(l_graphics) {
        l_graphics.setColor_1(this.f_backgroundColor)
        l_graphics.drawRect_4(this.getX_0(), this.f_y, this.getWidth_0(), this.getHeight_0())
        l_graphics.setColor_1(this.getColor_0())
        l_graphics.drawString_4(this.f_TOTAL, this.f_textX, this.f_y, 0)
        l_graphics.drawChars_6(this.f_totalCharArray, 0, this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), (this.f_textX + this.f_totalWidth), this.f_y, 0)
        l_graphics.drawString_4(this.f_rootNamesString, this.f_textX, this.f_textLine2Y, 0)
    }
}


