; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadObjectUtil extends JObject {
    f_NULL_PRIORITY_RUNNABLE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThreadObjectUtil")
            return
        ThreadObjectUtil.f_instance := ThreadObjectUtil().jinit_ThreadObjectUtil_0()
    }

    initFields_ThreadObjectUtil() {
        this.f_NULL_PRIORITY_RUNNABLE := NullPriorityRunnable().jinit_NullPriorityRunnable_0()
    }

    jinit_ThreadObjectUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ThreadObjectUtil()
        return this
    }
    static getInstance_0() {
        return ThreadObjectUtil.f_instance
    }
    notifyObject_1(l_anyType) {
    }
    waitObject_1(l_anyType) {
    }
    waitObjectFor_2(l_anyType, l_delay) {
    }
    processThread_1(l_runnable) {
        l_runnable.run_0()
    }
}


