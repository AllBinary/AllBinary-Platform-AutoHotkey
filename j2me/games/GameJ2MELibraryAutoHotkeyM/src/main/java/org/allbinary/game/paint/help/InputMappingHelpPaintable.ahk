; Generated Code Do Not Modify
; package org.allbinary.game.paint.help

class InputMappingHelpPaintable extends HelpPaintable {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_stringUtil := JNull
    f_basicColorFactory := JNull
    f_NONE := JNull
    f_EMPTY_STRING := JNull
    f_gameInputMappingArray := JNull
    f_keyMappingArray := JNull
    f_actionBasicColor := JNull
    f_inputBasicColorArray := JNull
    f_selectedBasicColor := JNull
    f_updateMyFontProperties := JNull
    static f_AND := " and "
    static f_SEP := ", "
    static f_MORE_THAN_TWO_IN_LIST_AND := ", and "

    initFields_InputMappingHelpPaintable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_keyMappingArray := JR.newArray(0, JNull)
        this.f_actionBasicColor := BasicColorUtil.getInstance_0().f_ZERO_ARRAY
        this.f_inputBasicColorArray := JR.newArray2(0, 0, JNull)
        this.f_updateMyFontProperties := UpdateMyFontProperties().jinit_UpdateMyFontProperties_0()
    }
    jinit_InputMappingHelpPaintable_3(l_gameInputMappingArray, l_backgroundBasicColor, l_basicColor) {
        this.jinit_HelpPaintable_3("Input Mapping", l_backgroundBasicColor, l_basicColor)
        this.initFields_InputMappingHelpPaintable()
        this.f_gameInputMappingArray := l_gameInputMappingArray
        this.update_2(this.f_NONE, this.f_NONE)
        if (((JR.eq(l_backgroundBasicColor, this.f_basicColorFactory.f_WHITE)) || (JR.eq(l_basicColor, this.f_basicColorFactory.f_WHITE)))) {
            this.f_selectedBasicColor := this.f_basicColorFactory.f_RED
        } else {
            this.f_selectedBasicColor := this.f_basicColorFactory.f_WHITE
        }
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_updateMyFontProperties := UpdateMyFontProperties().jinit_UpdateMyFontProperties_0()
        l_updateMyFontProperties.f_charHeight := l_font.getHeight_0()
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_inputInfo := this.f_inputInfo
        l_size := l_inputInfo.Length
        l_updateMyFontProperties.f_actionStringArray := JR.newArray(l_size, JNull)
        l_updateMyFontProperties.f_keymappingBeginWidthArray := JR.newArray(l_size, 0)
        l_updateMyFontProperties.f_actionStringDeltaXArray := JR.newArray(l_size, 0)
        l_updateMyFontProperties.f_inputDeltaXArray := JR.newArray2(l_size, 0, 0)
        l_updateMyFontProperties.f_sepArray := JR.newArray2(l_size, 0, JNull)
        l_updateMyFontProperties.f_sepWidthArray := JR.newArray2(l_size, 0, 0)
        l_list := JNull
        l_keyMappings := JNull
        l_actionString := JNull
        l_input := JNull
        l_size2 := 0
        l_index := 0
        jforN73818 := true
        while ((jforN73818 ? (jforN73818 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_list := this.f_keyMappingArray[l_index + 1]
            l_keyMappings := this.get_1(l_list)
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            l_actionString := l_stringMaker.append_1(l_inputInfo[l_index + 1]).append_1(this.f_commonSeps.f_COLON).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_commonSeps.f_SPACE).toString_0()
            l_updateMyFontProperties.f_actionStringArray[l_index + 1] := l_actionString
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            l_updateMyFontProperties.f_keymappingBeginWidthArray[l_index + 1] := ((l_font.stringWidth_1(l_stringMaker.append_1(l_updateMyFontProperties.f_actionStringArray[l_index + 1]).append_1(l_keyMappings).toString_0()) >> ((1) & 31)))
            l_updateMyFontProperties.f_actionStringDeltaXArray[l_index + 1] := l_font.stringWidth_1(l_actionString)
            l_size2 := l_list.size_0()
            l_updateMyFontProperties.f_inputDeltaXArray[l_index + 1] := JR.newArray(l_size2, 0)
            l_updateMyFontProperties.f_sepArray[l_index + 1] := JR.newArray(l_size2, JNull)
            l_updateMyFontProperties.f_sepWidthArray[l_index + 1] := JR.newArray(l_size2, 0)
            l_index2 := 0
            jforN74613 := true
            while ((jforN74613 ? (jforN74613 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_input := l_list.f_objectArray[l_index2 + 1]
                l_updateMyFontProperties.f_inputDeltaXArray[l_index + 1][l_index2 + 1] := l_font.stringWidth_1(l_input.getName_0())
                l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1] := this.f_EMPTY_STRING
                if ((JR.i32(l_index2 + 1) < l_list.size_0())) {
                    if ((l_list.size_0() == 2)) {
                        l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1] := InputMappingHelpPaintable.f_AND
                    } else {
                        if ((JR.i32(l_index2 + 2) == l_list.size_0())) {
                            l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1] := InputMappingHelpPaintable.f_MORE_THAN_TWO_IN_LIST_AND
                        } else {
                            l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1] := InputMappingHelpPaintable.f_SEP
                        }
                    }
                }
                if ((!JR.eq(l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1], this.f_EMPTY_STRING))) {
                    l_updateMyFontProperties.f_sepWidthArray[l_index + 1][l_index2 + 1] := l_font.stringWidth_1(l_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1])
                }
            }
        }
        this.f_updateMyFontProperties := l_updateMyFontProperties
        super.updateMeasurement_1(l_graphics)
    }
    update_2(l_selectedGameKey, l_selectedInput) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        this.f_logUtil.putF_3(l_stringMaker.append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1("selected GameKey: ").append_1(this.f_stringUtil.toString_1(l_selectedGameKey)).append_1(" Input: ").append_1(this.f_stringUtil.toString_1(l_selectedInput)).toString_0(), this, this.f_commonStrings.f_UPDATE)
        l_gameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0()
        l_size := this.f_gameInputMappingArray.Length
        l_keyInfo := JR.newArray(l_size, JNull)
        l_keyMappingArray := JR.newArray(l_size, JNull)
        l_actionBasicColor := JR.newArray(l_size, JNull)
        l_inputBasicColorArray := JR.newArray(l_size, JNull)
        l_gameInputMapping := JNull
        l_gameKey := JNull
        l_list := JNull
        l_index := 0
        jforN76301 := true
        while ((jforN76301 ? (jforN76301 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameInputMapping := this.f_gameInputMappingArray[l_index + 1]
            l_gameKey := l_gameInputMapping.getGameKey_0()
            l_list := l_gameKeyMapping.getInputMapping_0().getMappedInput_1(l_gameKey)
            l_size2 := l_list.size_0()
            l_inputBasicColorArray[l_index + 1] := JR.newArray(l_size2, JNull)
            l_index2 := 0
            jforN76529 := true
            while ((jforN76529 ? (jforN76529 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_inputBasicColorArray[l_index + 1][l_index2 + 1] := this.f_basicColor
            }
            if ((JR.eq(l_gameKey, l_selectedGameKey))) {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                this.f_logUtil.putF_3(l_stringMaker.append_1("Found: selected GameKey: ").append_1(this.f_stringUtil.toString_1(l_selectedGameKey)).toString_0(), this, this.f_commonStrings.f_UPDATE)
                l_actionBasicColor[l_index + 1] := this.f_selectedBasicColor
                l_indexOfSelectedInput := l_list.indexOf_1(l_selectedInput)
                if ((l_indexOfSelectedInput >= 0)) {
                    l_stringMaker.delete_2(0, l_stringMaker.length_0())
                    this.f_logUtil.putF_3(l_stringMaker.append_1("Found: selected Input: ").append_1(this.f_stringUtil.toString_1(l_selectedInput)).toString_0(), this, this.f_commonStrings.f_UPDATE)
                    l_inputBasicColorArray[l_index + 1][l_indexOfSelectedInput + 1] := this.f_selectedBasicColor
                }
            } else {
                l_actionBasicColor[l_index + 1] := this.f_basicColor
            }
            l_keyInfo[l_index + 1] := l_gameInputMapping.getName_0()
            l_keyMappingArray[l_index + 1] := l_list
        }
        this.f_keyMappingArray := l_keyMappingArray
        this.f_actionBasicColor := l_actionBasicColor
        this.f_inputBasicColorArray := l_inputBasicColorArray
        super.setInputInfoP_1(l_keyInfo)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    get_1(l_keyList) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_key := JNull
        l_size := l_keyList.size_0()
        l_index := 0
        jforN77719 := true
        while ((jforN77719 ? (jforN77719 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := l_keyList.f_objectArray[l_index + 1]
            l_stringBuffer.append_1(l_key.getName_0())
            if ((JR.i32(l_index + 1) < l_keyList.size_0())) {
                if ((l_keyList.size_0() == 2)) {
                    l_stringBuffer.append_1(InputMappingHelpPaintable.f_AND)
                } else {
                    if ((JR.i32(l_index + 2) == l_keyList.size_0())) {
                        l_stringBuffer.append_1(InputMappingHelpPaintable.f_MORE_THAN_TWO_IN_LIST_AND)
                    } else {
                        l_stringBuffer.append_1(InputMappingHelpPaintable.f_SEP)
                    }
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_halfWidth := this.f_displayInfo.getLastHalfWidth_0()
        l_graphics.setColor_1(this.f_basicColor.intValue_0())
        l_graphics.drawString_4(this.f_title, (l_halfWidth - this.f_titleBeginWidth), this.f_updateMyFontProperties.f_charHeight, this.f_anchor)
        l_inputInfo := this.f_inputInfo
        l_size := l_inputInfo.Length
        l_y := 0
        l_deltaX := 0
        l_size2 := 0
        l_actionString := JNull
        l_input := JNull
        l_list := JNull
        l_sep := JNull
        l_beginWidth := 0
        l_index := 0
        jforN78754 := true
        while ((jforN78754 ? (jforN78754 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_y := JR.i32((JR.i32(l_index + 3)) * this.f_updateMyFontProperties.f_charHeight)
            l_deltaX := 0
            l_list := this.f_keyMappingArray[l_index + 1]
            l_size2 := l_list.size_0()
            l_beginWidth := this.f_updateMyFontProperties.f_keymappingBeginWidthArray[l_index + 1]
            l_graphics.setColor_1(this.f_actionBasicColor[l_index + 1].intValue_0())
            l_actionString := this.f_updateMyFontProperties.f_actionStringArray[l_index + 1]
            l_graphics.drawString_4(l_actionString, JR.i32(JR.i32(l_halfWidth - l_beginWidth) + l_deltaX), l_y, this.f_anchor)
            l_deltaX := JR.i32(l_deltaX + this.f_updateMyFontProperties.f_actionStringDeltaXArray[l_index + 1])
            l_index2 := 0
            jforN79216 := true
            while ((jforN79216 ? (jforN79216 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                l_input := l_list.f_objectArray[l_index2 + 1]
                l_graphics.setColor_1(this.f_inputBasicColorArray[l_index + 1][l_index2 + 1].intValue_0())
                l_graphics.drawString_4(l_input.getName_0(), JR.i32(JR.i32(l_halfWidth - l_beginWidth) + l_deltaX), l_y, this.f_anchor)
                l_deltaX := JR.i32(l_deltaX + this.f_updateMyFontProperties.f_inputDeltaXArray[l_index + 1][l_index2 + 1])
                l_sep := this.f_updateMyFontProperties.f_sepArray[l_index + 1][l_index2 + 1]
                l_graphics.setColor_1(this.f_basicColor.intValue_0())
                l_graphics.drawString_4(l_sep, JR.i32(JR.i32(l_halfWidth - l_beginWidth) + l_deltaX), l_y, this.f_anchor)
                l_deltaX := JR.i32(l_deltaX + this.f_updateMyFontProperties.f_sepWidthArray[l_index + 1][l_index2 + 1])
            }
        }
    }
}


