; Generated Code Do Not Modify
; package org.allbinary.time

class StupidTimer extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_nullUtil := JNull
    f_threadObjectUtil := JNull

    initFields_StupidTimer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_nullUtil := NullUtil.getInstance_0()
        this.f_threadObjectUtil := ThreadObjectUtil.getInstance_0()
    }

    jinit_StupidTimer_0() {
        this.jinit_JObject_0()
        this.initFields_StupidTimer()
        return this
    }
    visitBool_1(l_visitorInterface) {
        l_result := l_visitorInterface.visit_1(this.f_nullUtil.f_NULL_OBJECT)
        l_result2 := l_result.booleanValue_0()
        return l_result2
    }
    visit_2(l_visitorInterface, l_timeDelayHelper) {
        l_tookTooLong := false
        l_WAITING_FOR := "Waiting for: "
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_WAITING_FOR).append_1(StringUtil.getInstance_0().toString_1(l_visitorInterface)).toString_0(), this, this.f_commonStrings.f_VISIT)
        l_index := 0
        while (this.visitBool_1(l_visitorInterface)) {
            if ((Mod(l_index, 10) == 0)) {
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_WAITING_FOR).appendint_1(l_index).toString_0(), this, this.f_commonStrings.f_VISIT)
            }
            l_index++
            if (true) {
                this.f_threadObjectUtil.waitObjectFor_2(this, 1800)
            }
            if (l_timeDelayHelper.isTimeTNT_0()) {
                l_tookTooLong := true
                break
            }
        }
        if (l_tookTooLong) {
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_VISIT, Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Took Too Long: ").append_1(StringUtil.getInstance_0().toString_1(l_visitorInterface)).toString_0()))
        } else {
            PreLogUtil.put_3(l_timeDelayHelper.toString_0(), this, this.f_commonStrings.f_VISIT)
        }
    }
    stopWaiting_0() {
        if (true) {
            this.f_threadObjectUtil.notifyObject_1(this)
        }
    }
}


