; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BasicTouchInputFactory extends JObject {
    f_logUtil := JNull
    f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY := JNull
    f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY := JNull
    f_SPECIAL_BUTTON_SIX := JNull
    f_SPECIAL_BUTTON_FIVE := JNull
    f_SPECIAL_BUTTON_FOUR := JNull
    f_SPECIAL_BUTTON_THREE := JNull
    f_SPECIAL_BUTTON_TWO := JNull
    f_SPECIAL_BUTTON_ONE := JNull
    f_UP := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_DOWN := JNull
    f_NONE := JNull
    f_initialized := false
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicTouchInputFactory")
            return
        BasicTouchInputFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_BasicTouchInputFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_initialized := false
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        if ((JR.eq(BasicTouchInputFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            BasicTouchInputFactory.f_instance := BasicTouchInputFactory().jinit_BasicTouchInputFactory_0()
        }
        return BasicTouchInputFactory.f_instance
    }
    jinit_BasicTouchInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicTouchInputFactory()
        l_MAX := InputFactory.getInstance_0().f_MAX
        this.f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 41), "Button 7 - Testing Only May Cross Over Key Values")
        this.f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 42), "Button 8 - Testing Only May Cross Over Key Values")
        this.f_SPECIAL_BUTTON_SIX := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 30), "Button 6")
        this.f_SPECIAL_BUTTON_FIVE := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 31), "Button 5")
        this.f_SPECIAL_BUTTON_FOUR := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 32), "Button 4")
        this.f_SPECIAL_BUTTON_THREE := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 33), "Button 3")
        this.f_SPECIAL_BUTTON_TWO := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 34), "Button 2")
        this.f_SPECIAL_BUTTON_ONE := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 35), "Button 1")
        this.f_UP := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 36), "Up Button")
        this.f_LEFT := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 37), "Left Button")
        this.f_RIGHT := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 38), "Right Button")
        this.f_DOWN := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 39), "Down Button")
        this.f_NONE := TouchButtonInput().jinit_TouchButtonInput_2(JR.i32(l_MAX - 40), "No Button")
        return this
    }
    init_1(l_inputToGameKeyMapping) {
        if ((!this.f_initialized)) {
            this.f_initialized := true
            this.f_list.add_1(this.f_UP)
            this.f_list.add_1(this.f_LEFT)
            this.f_list.add_1(this.f_RIGHT)
            this.f_list.add_1(this.f_DOWN)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_TWO)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_FOUR)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_THREE)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_ONE)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_FIVE)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_SIX)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_SIX)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
            this.f_list.add_1(this.f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
            this.updateAllFromList_2(this.f_list, l_inputToGameKeyMapping)
        }
    }
    updateAll_1(l_inputToGameKeyMapping) {
        this.updateAllFromList_2(this.f_list, l_inputToGameKeyMapping)
    }
    updateAllFromList_2(l_list, l_inputToGameKeyMapping) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).appendint_1(l_list.size_0()).toString_0(), this, "updateAll")
        l_touchButtonInput := JNull
        l_index := JR.i32(l_list.size_0() - 1)
        jforN71630 := true
        while ((jforN71630 ? (jforN71630 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_touchButtonInput := l_list.f_objectArray[l_index + 1]
            l_touchButtonInput.update_1(l_inputToGameKeyMapping)
        }
    }
    getList_0() {
        return this.f_list
    }
}


