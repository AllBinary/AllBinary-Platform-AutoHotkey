; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class NoButtonsBuilder extends BaseTouchInput {
    f_logUtil := JNull

    initFields_NoButtonsBuilder() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_NoButtonsBuilder_0() {
        this.jinit_BaseTouchInput_0()
        this.initFields_NoButtonsBuilder()
        return this
    }
    getList_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            l_list := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            return l_list
        } catch Any as jcaughtN67835e {
            jcaughtN67835 := JR.caught(jcaughtN67835e)
            if (JR.instanceOf(jcaughtN67835, "Exception")) {
                l_e := jcaughtN67835
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_LIST, l_e)
            return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
            } else {
                throw jcaughtN67835
            }
        }
    }
}


