; Generated Code Do Not Modify
; package org.allbinary.thread

class NullThread extends JObject {
    static f_NULL_THREAD := JNull

    static __New() {
        if (this.Prototype.__Class != "NullThread")
            return
        NullThread.f_NULL_THREAD := JThread().jinit_JThread_2(NullRunnable.getInstance_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
    }

    initFields_NullThread() {
    }

    jinit_NullThread_0() {
        this.jinit_JObject_0()
        this.initFields_NullThread()
        return this
    }
}


