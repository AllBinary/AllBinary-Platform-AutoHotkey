; Generated Code Do Not Modify
; package org.allbinary.canvas

class RunnableCanvas extends MyCanvas {
    static jinterfaces := " RunnableInterface "
    f_nullUtil := JNull
    f_stdUtil := JNull
    f_systemWrapper := JNull
    f_tsUtil := JNull
    f_thread_0 := JNull
    f_currentThread := JNull
    f_running := false
    f_loopTimeHelper := JNull
    f_runnableCanvasRefreshHelper := JNull
    f_commonLabels := JNull
    f_threadObjectUtil := JNull
    f_SET_RUNNING := JNull
    f_IS_RUNNING := JNull
    f_THREAD_6 := JNull
    f_NOT_EQUAL := JNull
    f_PAUSE_SLEEP := JNull
    f_START_PAUSE := JNull
    f_END_PAUSE := JNull
    f_PROCESS_LOOP_SLEEP := JNull
    f_pauseWait := 0
    f_notified := false

    initFields_RunnableCanvas() {
        this.f_nullUtil := NullUtil.getInstance_0()
        this.f_stdUtil := StdUtil.getInstance_0()
        this.f_systemWrapper := ABSystemWrapper.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_thread_0 := NullThread.f_NULL_THREAD
        this.f_currentThread := NullThread.f_NULL_THREAD
        this.f_loopTimeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(NullWaitGameRunnable.getInstance_0().f_WAIT)
        this.f_runnableCanvasRefreshHelper := Processor.getInstance_0()
        this.f_commonLabels := CommonLabels.getInstance_0()
        this.f_threadObjectUtil := ThreadObjectUtil.getInstance_0()
        this.f_SET_RUNNING := "setRunning"
        this.f_IS_RUNNING := "isRunning"
        this.f_THREAD_6 := "Thread: "
        this.f_NOT_EQUAL := " != "
        this.f_PAUSE_SLEEP := "pause sleep"
        this.f_START_PAUSE := "start pause - game thread sleep at: "
        this.f_END_PAUSE := "end pause - game thread sleep at: "
        this.f_PROCESS_LOOP_SLEEP := "processLoopSleep"
        this.f_pauseWait := 0
        this.f_notified := false
    }
    jinit_RunnableCanvas_3(l_commandListener, l_childNameList, l_hasParam) {
        this.jinit_MyCanvas_2(CommonStrings.getInstance_0().f_UNKNOWN, l_childNameList)
        this.initFields_RunnableCanvas()
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("RunnableCanvas delay: ").appendint_1(this.f_loopTimeHelper.f_delay).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_runnableCanvasRefreshHelper := RunnableCanvasRefreshHelper().jinit_RunnableCanvasRefreshHelper_1(this)
        if ((l_commandListener != JNull)) {
            this.initCommands_1(l_commandListener)
        } else if (l_hasParam) {
            this.f_logUtil.putF_3("commandListener was null", this, "initCommands")
        }
        return this
    }
    initCommands_1(l_cmdListener) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_NOT_IMPLEMENTED, this, "initCommands")
    }
    isMainCanvas_0() {
        if ((this.getCustomCommandListener_0() != JNull)) {
            return true
        } else {
            return false
        }
    }
    setThread_1(l_thread) {
        this.f_thread_0 := l_thread
    }
    setRunning_1(l_running) {
        this.f_running := l_running
        if ((!this.f_running)) {
            this.f_thread_0 := NullThread.f_NULL_THREAD
            if (true) {
                this.f_threadObjectUtil.notifyObject_1(this)
            }
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_IS_RUNNING).appendboolean_1(this.f_running).toString_0(), this, this.f_SET_RUNNING)
    }
    isRunning_0() {
        if ((JR.eq(this.f_thread_0, this.f_currentThread))) {
            return this.f_running
        } else {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_THREAD_6)
            if ((this.f_thread_0 != JNull)) {
                l_stringBuffer.append_1(this.f_thread_0.toString_0())
            }
            l_stringBuffer.append_1(this.f_NOT_EQUAL)
            if ((this.f_currentThread != JNull)) {
                l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.f_currentThread))
            }
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_IS_RUNNING)
            return false
        }
    }
    getLoopTimeHelperP_0() {
        return this.f_loopTimeHelper
    }
    setWait_1(l_wait) {
        this.f_loopTimeHelper.f_delay := l_wait
        this.f_pauseWait := (l_wait * 3)
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("setWait - delay: ").appendint_1(this.f_loopTimeHelper.f_delay).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
    }
    getWait_0() {
        return this.f_loopTimeHelper.f_delay
    }
    setCurrentThread_0() {
        this.f_currentThread := JThread.currentThread_0()
    }
    setCurrentThreadFake_0() {
        this.f_currentThread := this.f_thread_0
    }
    showNotify_0() {
        try {
            this.stopWaiting_0()
        } catch Any as jcaughtN80316e {
            jcaughtN80316 := JR.caught(jcaughtN80316e)
            if (JR.instanceOf(jcaughtN80316, "Exception")) {
                l_e := jcaughtN80316
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "showNotify", l_e)
            } else {
                throw jcaughtN80316
            }
        }
    }
    stopWaiting_0() {
        this.f_notified := true
        if (true) {
            this.f_threadObjectUtil.notifyObject_1(this)
        }
        this.repaint_0()
    }
    waitOnNotify_1_long(l_wait) {
        if ((!this.f_notified)) {
            if ((l_wait > 0)) {
                this.f_threadObjectUtil.waitObjectFor_2(this, l_wait)
            } else {
                this.f_threadObjectUtil.waitObject_1(this)
            }
        }
    }
    processSleep_0() {
        JThread.sleep_1(this.f_pauseWait)
    }
    isPausable_0() {
        return false
    }
    processGameSleep_1(l_sleep) {
        JThread.sleep_1(l_sleep)
    }
    processLoopSleep_0() {
        this.f_runnableCanvasRefreshHelper.process_0()
        if (this.isPaused_0()) {
            l_stringMaker := StringMaker().jinit_StringMaker_0()
            if ((this.isRunning_0() && (!this.isSingleThread_0()))) {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_currentTimeMillis := this.f_systemWrapper.currentTimeMillis_0()
                this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_START_PAUSE).appendlong_1(l_currentTimeMillis).append_1(this.f_PAUSE_SLEEP).appendlong_1(this.f_pauseWait).toString_0(), this, this.f_PROCESS_LOOP_SLEEP)
                while (((this.isPaused_0() && this.isRunning_0()) && (!this.isSingleThread_0()))) {
                    this.processSleep_0()
                    if ((!this.isPausable_0())) {
                        l_stringMaker.delete_2(0, l_stringMaker.length_0())
                        this.f_logUtil.putF_3(l_stringMaker.append_1(this.f_END_PAUSE).appendlong_1(l_currentTimeMillis).toString_0(), this, this.f_PROCESS_LOOP_SLEEP)
                        return
                    }
                }
            }
        }
        l_elapsedTime := this.f_loopTimeHelper.getElapsedTNT_0()
        l_wait := this.f_loopTimeHelper.f_delay
        if ((l_elapsedTime > l_wait)) {
            l_elapsedTime := l_wait
        } else {
            this.processGameSleep_1((l_wait - l_elapsedTime))
        }
    }
    isSingleThread_0() {
        return false
    }
    run_0() {
        this.setCurrentThread_0()
    }
    end2_0() {
    }
    getType_0() {
        return JR.i32(-(1))
    }
    waitOnNotify_1_int(a1) {
        return JR.superCall(MyCanvas, this, "waitOnNotify_1", "waitOnNotify_1", a1)
    }
    waitOnNotify_1(a1) {
        if (JR.isInt(a1))
            return this.waitOnNotify_1_long(a1)
        if (JR.isInt(a1))
            return this.waitOnNotify_1_int(a1)
        return this.waitOnNotify_1_long(a1)
    }
}


