; Generated Code Do Not Modify
; package org.allbinary.game.input

class InputFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_KEY_CODE_LABEL := JNull
    f_DEVICE_ID_LABEL := JNull
    f_MAX := 0
    f_inputIntegerArray := JNull
    f_NO_INPUT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputFactory")
            return
        InputFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_InputFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_KEY_CODE_LABEL := "KeyCode: "
        this.f_DEVICE_ID_LABEL := "DeviceId: "
        this.f_MAX := SmallIntegerSingletonFactory.getInstance_0().getMin_0()
        this.f_inputIntegerArray := JR.newArray(this.f_MAX, JNull)
        this.f_NO_INPUT := Input().jinit_Input_2(0, this.f_commonStrings.f_UNKNOWN)
    }
    static getInstance_0() {
        if ((JR.eq(InputFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            InputFactory.f_instance := InputFactory().jinit_InputFactory_0()
        }
        return InputFactory.f_instance
    }
    jinit_InputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputFactory()
        l_size := this.f_inputIntegerArray.Length
        l_index := 0
        jforN68493 := true
        while ((jforN68493 ? (jforN68493 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_inputIntegerArray[l_index + 1] := this.f_NO_INPUT
        }
        return this
    }
    add_2(l_id, l_input) {
        this.f_inputIntegerArray[l_id + 1] := l_input
    }
    getInstanceById_1(l_id) {
        if ((l_id < 0)) {
            l_id := JR.i32(-(l_id))
        }
        if ((l_id > this.f_inputIntegerArray.Length)) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Warning id: ").appendint_1(l_id).toString_0(), this, this.f_commonStrings.f_GET_INSTANCE)
            return this.f_NO_INPUT
        }
        return this.f_inputIntegerArray[l_id + 1]
    }
}


