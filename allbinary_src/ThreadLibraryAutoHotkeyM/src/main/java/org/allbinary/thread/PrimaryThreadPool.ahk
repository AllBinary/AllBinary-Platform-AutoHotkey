; Generated Code Do Not Modify
; package org.allbinary.thread

class PrimaryThreadPool extends ThreadPool {
    static f_THREAD_POOL := JNull

    static __New() {
        if (this.Prototype.__Class != "PrimaryThreadPool")
            return
        PrimaryThreadPool.f_THREAD_POOL := ThreadPool().jinit_ThreadPool_3("Primary", 1, ThreadPool.f_NORMAL_PRIORITY)
    }

    initFields_PrimaryThreadPool() {
    }
    static getInstance_0() {
        return PrimaryThreadPool.f_THREAD_POOL
    }
    jinit_PrimaryThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority)
        this.initFields_PrimaryThreadPool()
        return this
    }
    runTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(StringUtil.getInstance_0().toString_1(l_task)).appendlong_1(System.currentTimeMillis_0()).toString_0(), this, this.f_threadPoolStrings.f_ADD_TASK)
        super.runTask_1(l_task)
    }
    startTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_threadPoolStrings.f_START_TASK).append_1(StringUtil.getInstance_0().toString_1(l_task)).toString_0(), this, this.f_commonStrings.f_RUN)
    }
    completedTask_1(l_task) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_threadPoolStrings.f_COMPLETE_TASK).append_1(StringUtil.getInstance_0().toString_1(l_task)).toString_0(), this, this.f_commonStrings.f_RUN)
    }
}


