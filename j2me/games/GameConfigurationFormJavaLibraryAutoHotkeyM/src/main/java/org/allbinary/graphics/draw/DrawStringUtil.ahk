; Generated Code Do Not Modify
; package org.allbinary.graphics.draw

class DrawStringUtil extends JObject {
    f_EMPTY_STRING := JNull
    f_anchor := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DrawStringUtil")
            return
        DrawStringUtil.f_instance := DrawStringUtil().jinit_DrawStringUtil_0()
    }

    initFields_DrawStringUtil() {
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_anchor := Anchor.f_TOP_LEFT
    }

    jinit_DrawStringUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DrawStringUtil()
        return this
    }
    static getInstance_0() {
        return DrawStringUtil.f_instance
    }
    drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y) {
        l_width := ((l_graphics.getFont_0().substringWidth_3(l_string, l_offset, l_length) >> ((1) & 31)))
        try {
            l_graphics.drawSubstring_6(l_string, l_offset, l_length, JR.i32(l_x - l_width), l_y, this.f_anchor)
        } catch Any as jcaughtN68672e {
            jcaughtN68672 := JR.caught(jcaughtN68672e)
            if (JR.instanceOf(jcaughtN68672, "Exception")) {
                l_e := jcaughtN68672
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Exception: stringLength: ").appendint_1(l_string.length_0()).append_1(" offset: ").appendint_1(l_offset).append_1(" currentLength: ").appendint_1(l_length).toString_0(), this, "drawCenterString")
            } else {
                throw jcaughtN68672
            }
        }
    }
    drawCenterStrings_6(l_graphics, l_stringArray, l_maxWidth, l_charHeight, l_x, l_y) {
        l_extraLines := 0
        l_index := 0
        jforN69128 := true
        while ((jforN69128 ? (jforN69128 := false, true) : (l_index++, true)) && ((l_index < l_stringArray.Length))) {
            l_string := l_stringArray[l_index + 1]
            if ((!JR.eq(l_string, this.f_EMPTY_STRING))) {
                l_width := l_graphics.getFont_0().stringWidth_1(l_string)
                l_minTotalLines := 1
                if ((l_width > l_maxWidth)) {
                    l_minTotalLines := JR.i32((JR.idiv(l_width, l_maxWidth)) + 1)
                }
                l_linePortion := JR.idiv(l_string.length_0(), l_minTotalLines)
                l_offset := 0
                l_currentLength := l_linePortion
                l_size := l_string.length_0()
                while ((l_offset < l_size)) {
                    if ((JR.i32(l_offset + l_currentLength) > l_size)) {
                        l_currentLength := JR.i32(l_size - l_offset)
                    }
                    if ((JR.i32(l_offset + l_currentLength) != l_size)) {
                        while (((l_currentLength > 0) && (l_stringArray[l_index + 1].charAt_1(JR.i32(l_offset + l_currentLength)) != 32))) {
                            l_currentLength--
                        }
                        if ((l_currentLength <= 4)) {
                            l_currentLength := l_linePortion
                        }
                    }
                    this.drawCenterString_6(l_graphics, l_string, l_offset, l_currentLength, l_x, JR.i32(l_y + (JR.i32((JR.i32(l_index + (l_extraLines++))) * l_charHeight))))
                    l_offset := JR.i32(l_offset + l_currentLength)
                    l_currentLength := l_linePortion
                }
                l_extraLines--
            }
        }
    }
}


