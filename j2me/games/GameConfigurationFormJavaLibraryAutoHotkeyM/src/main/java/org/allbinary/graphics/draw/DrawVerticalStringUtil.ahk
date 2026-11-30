; Generated Code Do Not Modify
; package org.allbinary.graphics.draw

class DrawVerticalStringUtil extends JObject {
    f_EMPTY_STRING := JNull
    f_anchor := 0
    f_charHeight := 0
    f_offsetY := 0
    f_offsetXArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DrawVerticalStringUtil")
            return
        DrawVerticalStringUtil.f_instance := DrawVerticalStringUtil().jinit_DrawVerticalStringUtil_0()
    }

    initFields_DrawVerticalStringUtil() {
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_offsetXArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY
    }

    jinit_DrawVerticalStringUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DrawVerticalStringUtil()
        return this
    }
    static getInstance_0() {
        return DrawVerticalStringUtil.f_instance
    }
    updateMeasurement_2(l_graphics, l_string) {
        l_openGLFeatureUtil := OpenGLFeatureUtil.getInstance_0()
        l_font := l_graphics.getFont_0()
        this.f_charHeight := l_font.getHeight_0()
        this.f_offsetY := 0
        if (J2MEUtil.isHTML_0()) {
            this.f_charHeight := JR.i32(this.f_charHeight + 1)
        } else if (l_openGLFeatureUtil.isAnyThreed_0()) {
            this.f_charHeight := JR.i32(this.f_charHeight + 2)
            if (AndroidUtil.isAndroid_0()) {
            } else {
                this.f_offsetY := JR.i32(2 + (JR.idiv(JR.i32(this.f_charHeight * 2), 3)))
            }
        }
        l_size := l_string.length_0()
        l_aChar := 0
        l_offsetXArray := JR.newArray(l_size, 0)
        l_index := JR.i32(l_size - 1)
        jforN69186 := true
        while ((jforN69186 ? (jforN69186 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_aChar := l_string.charAt_1(l_index)
            if (l_openGLFeatureUtil.isAnyThreed_0()) {
                l_offsetXArray[l_index + 1] := JR.idiv(l_font.charWidth_1(l_aChar), 2)
            }
        }
        this.f_offsetXArray := l_offsetXArray
    }
    paintVerticle_5(l_graphics, l_string, l_x, l_y, l_anchor) {
        l_size := l_string.length_0()
        l_aChar := 0
        l_index := JR.i32(l_size - 1)
        jforN69579 := true
        while ((jforN69579 ? (jforN69579 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_aChar := l_string.charAt_1(l_index)
            l_graphics.drawChar_4(l_aChar, JR.i32(l_x + this.f_offsetXArray[l_index + 1]), JR.i32(JR.i32(l_y + (JR.i32(this.f_charHeight * l_index))) + this.f_offsetY), l_anchor)
        }
    }
    drawCenterString_6(l_graphics, l_string, l_offset, l_length, l_x, l_y) {
        l_width := ((l_graphics.getFont_0().substringWidth_3(l_string, l_offset, l_length) >> ((1) & 31)))
        try {
            l_graphics.drawSubstring_6(l_string, l_offset, l_length, JR.i32(l_x - l_width), l_y, this.f_anchor)
        } catch Any as jcaughtN70069e {
            jcaughtN70069 := JR.caught(jcaughtN70069e)
            if (JR.instanceOf(jcaughtN70069, "Exception")) {
                l_e := jcaughtN70069
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1("Exception: stringLength: ").appendint_1(l_string.length_0()).append_1(" offset: ").appendint_1(l_offset).append_1(" currentLength: ").appendint_1(l_length).toString_0(), this, "drawCenterString")
            } else {
                throw jcaughtN70069
            }
        }
    }
    drawCenterStrings_5(l_graphics, l_stringArray, l_maxWidth, l_x, l_y) {
        l_extraLines := 0
        l_index := 0
        jforN70525 := true
        while ((jforN70525 ? (jforN70525 := false, true) : (l_index++, true)) && ((l_index < l_stringArray.Length))) {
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
                    this.drawCenterString_6(l_graphics, l_string, l_offset, l_currentLength, l_x, JR.i32(l_y + (JR.i32((JR.i32(l_index + (l_extraLines++))) * this.f_charHeight))))
                    l_offset := JR.i32(l_offset + l_currentLength)
                    l_currentLength := l_linePortion
                }
                l_extraLines--
            }
        }
    }
}


