; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping

class InputToGameKeyMapping extends InputMapping {
    f_gameKeyFactory := JNull
    f_mappedGameKeys := JNull
    f_platformToGameKeyMapping := JNull
    f_negativePlatformToGameKeyMapping := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputToGameKeyMapping")
            return
        InputToGameKeyMapping.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_InputToGameKeyMapping() {
        this.f_gameKeyFactory := GameKeyFactory.getInstance_0()
        this.f_mappedGameKeys := [this.f_gameKeyFactory.f_UP, this.f_gameKeyFactory.f_DOWN, this.f_gameKeyFactory.f_LEFT, this.f_gameKeyFactory.f_RIGHT]
        this.f_platformToGameKeyMapping := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
        this.f_negativePlatformToGameKeyMapping := JR.newArray(0, JNull)
    }
    static getNullInstance_0() {
        if ((JR.eq(InputToGameKeyMapping.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            InputToGameKeyMapping.f_instance := InputToGameKeyMapping().jinit_InputToGameKeyMapping_0()
        }
        return InputToGameKeyMapping.f_instance
    }
    jinit_InputToGameKeyMapping_0() {
        this.jinit_InputMapping_0()
        this.initFields_InputToGameKeyMapping()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.clear_0()
        return this
    }
    clear_0() {
        l_index := JR.i32(this.f_platformToGameKeyMapping.Length - 1)
        jforN75515 := true
        while ((jforN75515 ? (jforN75515 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_platformToGameKeyMapping[l_index + 1] := this.f_gameKeyFactory.f_NONE
        }
    }
    removeAll_0() {
        super.removeAll_0()
        this.clear_0()
    }
    addMapping_1(l_inputToGameKeyMapping) {
        l_index := JR.i32(l_inputToGameKeyMapping.getMaxMappable_0() - 1)
        jforN75753 := true
        while ((jforN75753 ? (jforN75753 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_input := l_inputToGameKeyMapping.getInstance_1(l_index)
            if ((!JR.eq(l_input, this.f_gameKeyFactory.f_NONE))) {
                this.addAll_2(l_input, l_inputToGameKeyMapping.getMappedInput_1(l_input))
            }
        }
    }
    addAll_2(l_input, l_list) {
        l_index := JR.i32(l_list.size_0() - 1)
        jforN76073 := true
        while ((jforN76073 ? (jforN76073 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_mappedToInput := l_list.f_objectArray[l_index + 1]
            this.add_2(l_input, l_mappedToInput)
        }
    }
    add_2(l_input, l_mappedToInput) {
        super.add_2(l_input, l_mappedToInput)
        this.set_2(l_input, l_mappedToInput)
    }
    remove_2(l_input, l_mappedToInput) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_input)).append_1(" == ").append_1(StringUtil.getInstance_0().toString_1(l_mappedToInput)).toString_0(), this, "InputToGameKeyMapping::remove")
        super.remove_2(l_input, l_mappedToInput)
        this.set_2(l_input, this.f_gameKeyFactory.f_NONE)
    }
    set_2(l_input, l_mappedToInput) {
        l_id := l_mappedToInput.getId_0()
        if (((l_id >= 0) && (l_id < this.f_platformToGameKeyMapping.Length))) {
            this.f_platformToGameKeyMapping[l_id + 1] := l_input
        }
    }
    getMaxMappable_0() {
        return this.f_platformToGameKeyMapping.Length
    }
    getReverseInstance_1(l_id) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_inputFactory := InputFactory.getInstance_0()
        l_index := 0
        jforN77192 := true
        while ((jforN77192 ? (jforN77192 := false, true) : (l_index++, true)) && ((l_index < this.f_platformToGameKeyMapping.Length))) {
            if ((this.f_platformToGameKeyMapping[l_index + 1].getId_0() == l_id)) {
                l_input := l_inputFactory.getInstanceById_1(l_index)
                if ((l_input != JNull)) {
                    l_list.add_1(l_input)
                }
            }
        }
        return l_list
    }
    initGameKey_2(l_canvas, l_gameKey) {
        l_key := l_canvas.getKeyCode_1(l_gameKey.getId_0())
        if (((l_key < 0) && (JR.i32(-(l_key)) < this.f_negativePlatformToGameKeyMapping.Length))) {
            this.f_negativePlatformToGameKeyMapping[JR.i32(-(l_key)) + 1] := l_gameKey
        } else if ((l_key > 0)) {
            if ((JR.eq(this.f_platformToGameKeyMapping[l_key + 1], this.f_gameKeyFactory.f_NONE))) {
                this.f_platformToGameKeyMapping[l_key + 1] := l_gameKey
            }
        } else {
            PreLogUtil.putOE_4(StringMaker().jinit_StringMaker_0().append_1(l_gameKey.toString_0()).append_1(CommonSeps.getInstance_0().f_COLON_SEP).appendint_1(l_key).toString_0(), this, this.f_commonStrings.f_INIT, Exception().jinit_Exception_0())
        }
    }
    getSmallestCanvasGameKeyCode_1(l_canvas) {
        l_nextKey := 0
        l_smallestKey := 0
        l_index := this.f_mappedGameKeys.Length
        while ((((--l_index) >= 0))) {
            l_nextKey := l_canvas.getKeyCode_1(this.f_mappedGameKeys[l_index + 1].getId_0())
            if ((l_nextKey < l_smallestKey)) {
                l_smallestKey := l_nextKey
            }
        }
        return l_smallestKey
    }
    init_1(l_canvas) {
        try {
            l_negativePlatformToGameKeyMapping := JR.newArray(0, JNull)
            l_smallestKey := this.getSmallestCanvasGameKeyCode_1(l_canvas)
            if ((l_smallestKey < 0)) {
                l_smallestKey--
                if ((l_smallestKey < JR.i32(-(256)))) {
                    l_smallestKey := JR.i32(-(256))
                }
                l_negativePlatformToGameKeyMapping := JR.newArray(JR.i32(-(l_smallestKey)), JNull)
                l_index := l_negativePlatformToGameKeyMapping.Length
                while ((((--l_index) >= 0))) {
                    l_negativePlatformToGameKeyMapping[l_index + 1] := this.f_gameKeyFactory.f_NONE
                }
                this.f_negativePlatformToGameKeyMapping := l_negativePlatformToGameKeyMapping
            }
            l_index := this.f_mappedGameKeys.Length
            while ((((--l_index) >= 0))) {
                this.initGameKey_2(l_canvas, this.f_mappedGameKeys[l_index + 1])
            }
        } catch Any as jcaughtN78371e {
            jcaughtN78371 := JR.caught(jcaughtN78371e)
            if (true) {
                l_t := jcaughtN78371
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_t)
            } else {
                throw jcaughtN78371
            }
        }
    }
    getInstanceForCanvas_2(l_canvas, l_id) {
        if (((l_id >= 0) && (l_id < this.f_platformToGameKeyMapping.Length))) {
            return this.f_platformToGameKeyMapping[l_id + 1]
        } else if (((l_id < 0) && (JR.i32(-(l_id)) < this.f_negativePlatformToGameKeyMapping.Length))) {
            return this.f_negativePlatformToGameKeyMapping[JR.i32(-(l_id)) + 1]
        } else {
            return this.f_gameKeyFactory.f_NONE
        }
    }
    getInstance_1(l_id) {
        if (((l_id >= 0) && (l_id < this.f_platformToGameKeyMapping.Length))) {
            return this.f_platformToGameKeyMapping[l_id + 1]
        } else if (((l_id < 0) && (JR.i32(-(l_id)) < this.f_negativePlatformToGameKeyMapping.Length))) {
            return this.f_negativePlatformToGameKeyMapping[JR.i32(-(l_id)) + 1]
        } else {
            return this.f_gameKeyFactory.f_NONE
        }
    }
}


