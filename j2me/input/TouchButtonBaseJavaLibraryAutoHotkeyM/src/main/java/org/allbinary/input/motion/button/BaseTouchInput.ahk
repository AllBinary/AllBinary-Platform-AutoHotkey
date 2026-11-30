; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class BaseTouchInput extends JObject {
    f_commonStrings := JNull
    f_basicArrayListUtil := JNull

    initFields_BaseTouchInput() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_BaseTouchInput_0() {
        this.jinit_JObject_0()
        this.initFields_BaseTouchInput()
        return this
    }
    getList_0() {
        return this.f_basicArrayListUtil.getImmutableInstance_0()
    }
    toString_0() {
        return JR.getClass(this).getName_0()
    }
}


