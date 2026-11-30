; Generated Code Do Not Modify
; package org.allbinary.game.paint.help

class BasicInputMappingHelpPaintable extends HelpPaintable {
    f_gameInputMappingArray := JNull
    f_NONE := JNull

    initFields_BasicInputMappingHelpPaintable() {
        this.f_NONE := GameKeyFactory.getInstance_0().f_NONE
    }
    jinit_BasicInputMappingHelpPaintable_2(l_gameInputMappingArray, l_basicColor) {
        this.jinit_HelpPaintable_3("Help Screen", BasicColorFactory.getInstance_0().f_BLACK, l_basicColor)
        this.initFields_BasicInputMappingHelpPaintable()
        this.f_gameInputMappingArray := l_gameInputMappingArray
        this.update_2(this.f_NONE, this.f_NONE)
        return this
    }
    update_2(l_selectedGameKey, l_selectedInput) {
        l_gameKeyMapping := PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0()
        l_EQUAL := " = "
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_size := this.f_gameInputMappingArray.Length
        l_keyInfo := JR.newArray(l_size, JNull)
        l_gameInputMapping := JNull
        l_gameKey := JNull
        l_list := JNull
        l_index := 0
        jforN69670 := true
        while ((jforN69670 ? (jforN69670 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameInputMapping := this.f_gameInputMappingArray[l_index + 1]
            l_gameKey := l_gameInputMapping.getGameKey_0()
            l_list := l_gameKeyMapping.getInputMapping_0().getMappedInput_1(l_gameKey)
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            l_keyInfo[l_index + 1] := l_stringMaker.append_1(l_gameInputMapping.getName_0()).append_1(l_EQUAL).append_1(this.get_1(l_list)).toString_0()
        }
        super.setInputInfoP_1(l_keyInfo)
    }
    get_1(l_keyList) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_AND := "and "
        l_key := JNull
        l_size := l_keyList.size_0()
        l_index := 0
        jforN70346 := true
        while ((jforN70346 ? (jforN70346 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := l_keyList.f_objectArray[l_index + 1]
            l_stringBuffer.append_1(l_key.getName_0())
            if ((JR.i32(l_index + 1) < l_keyList.size_0())) {
                if ((l_keyList.size_0() == 2)) {
                    l_stringBuffer.append_1(l_commonSeps.f_SPACE).append_1(l_AND)
                } else {
                    if ((JR.i32(l_index + 2) == l_keyList.size_0())) {
                        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
                        l_stringBuffer.append_1(l_AND)
                    } else {
                        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
                    }
                }
            }
        }
        return l_stringBuffer.toString_0()
    }
}


