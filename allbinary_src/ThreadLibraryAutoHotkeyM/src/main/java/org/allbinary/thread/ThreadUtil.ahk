; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadUtil extends JObject {
    f_logUtil := JNull
    f_JOIN := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThreadUtil")
            return
        ThreadUtil.f_instance := ThreadUtil().jinit_ThreadUtil_0()
    }

    initFields_ThreadUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_JOIN := "join"
    }

    jinit_ThreadUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ThreadUtil()
        return this
    }
    static getInstance_0() {
        return ThreadUtil.f_instance
    }
    isRunning_1(l_thread) {
        if (((l_thread != JNull) && l_thread.isAlive_0())) {
            return true
        } else {
            return false
        }
    }
    join_1(l_thread) {
        if (ThreadUtil.getInstance_0().isRunning_1(l_thread)) {
            this.f_logUtil.putF_3("Waiting for Thread To Join/End", this, this.f_JOIN)
            l_thread.join_0()
        }
    }
}


