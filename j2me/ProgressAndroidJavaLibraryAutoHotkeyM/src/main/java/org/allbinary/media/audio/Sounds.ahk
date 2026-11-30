; Generated Code Do Not Modify
; package org.allbinary.media.audio

class Sounds extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_soundStrings := JNull
    f_soundsFactoryInterface := JNull

    initFields_Sounds() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_soundStrings := SoundStrings.getInstance_0()
    }
    jinit_Sounds_1(l_soundsFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_Sounds()
        this.f_soundsFactoryInterface := l_soundsFactoryInterface
        return this
    }
    init_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_INIT)
        l_commonLabels := CommonLabels.getInstance_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        this.f_soundsFactoryInterface.init_0()
        l_soundInterfaceArray := this.f_soundsFactoryInterface.getSoundInterfaceArray_0()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_indexInteger := JNull
        l_indexString := JNull
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_i := 0
        jforN82505 := true
        while ((jforN82505 ? (jforN82505 := false, true) : (l_i++, true)) && ((l_i < l_soundInterfaceArray.Length))) {
            l_soundInterfaceCanBeNull := l_soundInterfaceArray[l_i + 1]
            if ((l_soundInterfaceCanBeNull != JNull)) {
                l_indexInteger := l_smallIntegerSingletonFactory.getAt_1(l_i)
                l_indexString := l_indexInteger.toString_0()
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(l_commonLabels.f_INDEX_LABEL)
                l_stringBuffer.append_1(l_indexString)
                l_stringBuffer.append_1(this.f_soundStrings.f_SOUND)
                l_stringBuffer.append_1(JR.getClass(l_soundInterfaceCanBeNull).getName_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_INIT)
                l_soundInterfaceCanBeNull.init_0()
                l_progressCanvas.addNormalPortion_2(100, StringMaker().jinit_StringMaker_0().append_1(this.f_soundStrings.f_INIT_SOUND).append_1(l_indexString).toString_0())
            }
        }
        this.f_soundsFactoryInterface.setInitialized_1(true)
        this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, this.f_commonStrings.f_INIT)
    }
    stopAll_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_soundStrings.f_STOP_ALL)
        l_soundInterfaceArray := this.f_soundsFactoryInterface.getSoundInterfaceArray_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_player := JNull
        l_index := 0
        jforN83456 := true
        while ((jforN83456 ? (jforN83456 := false, true) : (l_index++, true)) && ((l_index < l_soundInterfaceArray.Length))) {
            if ((l_soundInterfaceArray[l_index + 1] != JNull)) {
                l_player := l_soundInterfaceArray[l_index + 1].getPlayerP_0()
                if ((l_player != JNull)) {
                    l_player.stop_0()
                    l_progressCanvas.addPortion_3(100, this.f_soundStrings.f_STOPPING_SOUND, l_index)
                }
            }
        }
    }
    closeAll_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_soundStrings.f_CLOSE_ALL)
        l_soundInterfaceArray := this.f_soundsFactoryInterface.getSoundInterfaceArray_0()
        l_progressCanvas := ProgressCanvasFactory.getInstance_0()
        l_player := JNull
        l_index := 0
        jforN83962 := true
        while ((jforN83962 ? (jforN83962 := false, true) : (l_index++, true)) && ((l_index < l_soundInterfaceArray.Length))) {
            if ((l_soundInterfaceArray[l_index + 1] != JNull)) {
                l_player := l_soundInterfaceArray[l_index + 1].getPlayerP_0()
                if ((l_player != JNull)) {
                    l_player.close_0()
                    l_progressCanvas.addPortion_3(100, this.f_soundStrings.f_CLOSING_SOUND, l_index)
                }
            }
        }
    }
}


