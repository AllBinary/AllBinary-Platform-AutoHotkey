; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class CurrentlyPressedTouchButtonSingletonDebug extends CurrentlyPressedTouchButtonSingleton {
    f_string := JNull
    f_listString := JNull
    f_appendText := JNull
    f_PRESSED_AND_FIRED := JNull
    f_PRESSED_AND_NOT_FIRED := JNull
    f_ASSOCIATED_RELEASED_AND_FIRED := JNull
    f_RELEASED_AND_FIRED := JNull
    f_RELEASED_AND_FIRED_2 := JNull
    f_RELEASED_AND_NOT_FIRED := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "CurrentlyPressedTouchButtonSingletonDebug")
            return
        CurrentlyPressedTouchButtonSingletonDebug.f_instanceC := CurrentlyPressedTouchButtonSingletonDebug().jinit_CurrentlyPressedTouchButtonSingletonDebug_0()
    }

    initFields_CurrentlyPressedTouchButtonSingletonDebug() {
        this.f_string := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_listString := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_appendText := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_PRESSED_AND_FIRED := "pressed & fired"
        this.f_PRESSED_AND_NOT_FIRED := "pressed in button but not fired"
        this.f_ASSOCIATED_RELEASED_AND_FIRED := "assoc. rel & fired"
        this.f_RELEASED_AND_FIRED := "rel & fired 1"
        this.f_RELEASED_AND_FIRED_2 := "rel & fired 2"
        this.f_RELEASED_AND_NOT_FIRED := "rel & not fired"
    }

    jinit_CurrentlyPressedTouchButtonSingletonDebug_0() {
        this.jinit_CurrentlyPressedTouchButtonSingleton_0()
        this.initFields_CurrentlyPressedTouchButtonSingletonDebug()
        return this
    }
    static getInstance_0() {
        return CurrentlyPressedTouchButtonSingletonDebug.f_instanceC
    }
    appendTouchButtonInput_2(l_append, l_touchButtonInput) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_touchButtonInput.toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_append)
        this.f_appendText := l_stringBuffer.toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
    }
    append_1(l_append) {
        this.f_appendText := StringMaker().jinit_StringMaker_0().append_1(this.f_appendText).append_1(l_append).toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
    }
    clearLog_2(l_x, l_y) {
        this.f_appendText := StringMaker().jinit_StringMaker_0().append_1(GPoint.toStringStatic_3(l_x, l_y, 0)).append_1(CommonSeps.getInstance_0().f_SPACE).toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
    }
    releaseAndNotFired_0() {
        this.append_1(this.f_RELEASED_AND_NOT_FIRED)
    }
    releaseAndFired_1(l_touchButtonInput) {
        this.appendTouchButtonInput_2(this.f_RELEASED_AND_FIRED, l_touchButtonInput)
    }
    releaseAndFired2_1(l_touchButtonInput) {
        this.appendTouchButtonInput_2(this.f_RELEASED_AND_FIRED_2, l_touchButtonInput)
    }
    releaseAndFiredAssociated_1(l_touchButtonInput) {
        this.appendTouchButtonInput_2(this.f_ASSOCIATED_RELEASED_AND_FIRED, l_touchButtonInput)
    }
    pressedAndFired_1(l_touchButtonInput) {
        this.appendTouchButtonInput_2(this.f_PRESSED_AND_FIRED, l_touchButtonInput)
    }
    pressedAndNotFired_1(l_touchButtonInput) {
        this.appendTouchButtonInput_2(this.f_PRESSED_AND_NOT_FIRED, l_touchButtonInput)
    }
    removeAt_1(l_index) {
        l_touchButtonInput := super.removeAt_1(l_index)
        this.f_listString := this.f_list.toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
        return l_touchButtonInput
    }
    remove_1(l_touchButtonInput) {
        l_isRemoved := super.remove_1(l_touchButtonInput)
        this.f_listString := this.f_list.toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
        return l_isRemoved
    }
    add_1(l_touchButtonInput) {
        super.add_1(l_touchButtonInput)
        this.f_listString := this.f_list.toString_0()
        this.f_string := StringMaker().jinit_StringMaker_0().append_1(this.f_listString).append_1(this.f_appendText).toString_0()
    }
    toString_0() {
        return this.f_string
    }
}


