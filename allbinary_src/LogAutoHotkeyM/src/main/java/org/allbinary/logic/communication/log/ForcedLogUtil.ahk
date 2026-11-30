; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class ForcedLogUtil extends JObject {

    initFields_ForcedLogUtil() {
    }

    jinit_ForcedLogUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ForcedLogUtil()
        return this
    }
    static log_2(l_message, l_anyType) {
        try {
            throw JR.throwable(Exception().jinit_Exception_1(l_message))
        } catch Any as jcaughtN66471e {
            jcaughtN66471 := JR.caught(jcaughtN66471e)
            if (JR.instanceOf(jcaughtN66471, "Exception")) {
                l_e := jcaughtN66471
            PreLogUtil.putOE_4(CommonStrings.getInstance_0().f_EXCEPTION, l_anyType, "log", l_e)
            } else {
                throw jcaughtN66471
            }
        }
    }
}


