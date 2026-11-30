; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchButtonsListBuilder extends BaseTouchInput {
    f_baseTouchInputList := JNull

    initFields_TouchButtonsListBuilder() {
        this.f_baseTouchInputList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_TouchButtonsListBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_TouchButtonsListBuilder()
        return this
    }
    addList_1(l_list) {
        l_size := this.f_baseTouchInputList.size_0()
        l_baseTouchInput := JNull
        l_index := 0
        jforN66815 := true
        while ((jforN66815 ? (jforN66815 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_baseTouchInput := this.f_baseTouchInputList.get_1(l_index)
            l_list.addAllList_1(l_baseTouchInput.getList_0())
        }
    }
    add_1(l_baseTouchInput) {
        this.f_baseTouchInputList.add_1(l_baseTouchInput)
    }
}


