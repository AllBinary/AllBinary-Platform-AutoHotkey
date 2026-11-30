; Generated Code Do Not Modify
; package org.allbinary.thread

class SecondaryThreadPool extends ThreadPool {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SecondaryThreadPool")
            return
        SecondaryThreadPool.f_instance := SecondaryThreadPool().jinit_SecondaryThreadPool_3("Secondary", 1, ThreadPool.f_NORMAL_PRIORITY)
    }

    initFields_SecondaryThreadPool() {
    }
    static getInstance_0() {
        return SecondaryThreadPool.f_instance
    }
    jinit_SecondaryThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority)
        this.initFields_SecondaryThreadPool()
        return this
    }
    runTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(StringUtil.getInstance_0().toString_1(l_task)).appendlong_1(System.currentTimeMillis_0()).toString_0(), this, this.f_threadPoolStrings.f_ADD_TASK)
        super.runTask_1(l_task)
    }
    startTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_threadPoolStrings.f_START_TASK).append_1(StringUtil.getInstance_0().toString_1(l_task)).appendlong_1(System.currentTimeMillis_0()).toString_0(), this, this.f_commonStrings.f_RUN)
    }
    completedTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_threadPoolStrings.f_COMPLETE_TASK).append_1(StringUtil.getInstance_0().toString_1(l_task)).appendlong_1(System.currentTimeMillis_0()).toString_0(), this, this.f_commonStrings.f_RUN)
    }
}


