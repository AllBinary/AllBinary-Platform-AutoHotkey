; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class CommandTextItemArrayFactory extends JObject {
    f_list := JNull
    f_visitorInterface := JNull

    initFields_CommandTextItemArrayFactory() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_CommandTextItemArrayFactory_1(l_visitorInterface) {
        this.jinit_JObject_0()
        this.initFields_CommandTextItemArrayFactory()
        this.f_visitorInterface := l_visitorInterface
        return this
    }
    getInstance_3(l_vector, l_backgroundBasicColor, l_foregroundBasicColor) {
        l_vectorUtil := VectorUtil.getInstance_0()
        l_size := l_vectorUtil.getSize_1(l_vector)
        this.f_list.clear_0()
        l_textItem := JNull
        l_priorityLimit := 7
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_isLargeEnoughDisplayForBigMenu := (((l_displayInfo.isPortrait_0() && (l_displayInfo.getLastHeight_0() >= ScreenInfo.getInstance_0().f_MEDIUM_WIDTH))) || (((!l_displayInfo.isPortrait_0()) && (l_displayInfo.getLastWidth_0() >= ScreenInfo.getInstance_0().f_MEDIUM_WIDTH))))
        if (((!l_isLargeEnoughDisplayForBigMenu) && (l_size > 3))) {
            l_priorityLimit := 3
        }
        l_command := JNull
        l_index := 0
        jforN73687 := true
        while ((jforN73687 ? (jforN73687 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_command := l_vectorUtil.elementAt_2(l_vector, l_index)
            if ((l_command.getPriority_0() < l_priorityLimit)) {
                l_aBoolean := this.f_visitorInterface.visit_1(l_command)
                if (l_aBoolean.booleanValue_0()) {
                    l_textItem := CommandTextItem().jinit_CommandTextItem_5(l_command, LcduiImageItem.f_LAYOUT_DEFAULT, StringUtil.getInstance_0().f_EMPTY_STRING, l_backgroundBasicColor, l_foregroundBasicColor)
                    this.f_list.add_1(l_textItem)
                }
            }
        }
        l_textItemArray := JR.newArray(this.f_list.size_0(), JNull)
        l_size2 := l_textItemArray.Length
        l_index := 0
        jforN74222 := true
        while ((jforN74222 ? (jforN74222 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_textItemArray[l_index + 1] := this.f_list.f_objectArray[l_index + 1]
        }
        return l_textItemArray
    }
}


