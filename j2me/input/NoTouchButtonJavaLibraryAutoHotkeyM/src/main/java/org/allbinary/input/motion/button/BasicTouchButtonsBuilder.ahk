; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BasicTouchButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicTouchButtonsBuilder")
            return
        BasicTouchButtonsBuilder.f_SINGLETON := BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder_0()
    }

    initFields_BasicTouchButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_BasicTouchButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_BasicTouchButtonsBuilder()
        return this
    }
    static getInstance_0() {
        return BasicTouchButtonsBuilder.f_SINGLETON
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_GET_LIST)
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            return l_list
        } catch Any as jcaughtN68045e {
            jcaughtN68045 := JR.caught(jcaughtN68045e)
            if (JR.instanceOf(jcaughtN68045, "Exception")) {
                l_e := jcaughtN68045
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_LIST, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN68045
            }
        }
    }
}


