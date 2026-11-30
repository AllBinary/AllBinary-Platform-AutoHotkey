; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadPool extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_NULL_RUNNABLE := JNull
    f_threadPoolStrings := JNull
    f_threadObjectUtil := JNull
    f_poolName := JNull
    f_priority := 0
    f_isAlive := false
    f_taskQueue := JNull
    f_threadID := 0
    f_numThreads := 0
    f_runningTask := false
    static f_ROOT_NAME := "-PooledThread-"
    static f_NORMAL_PRIORITY := 0

    static __New() {
        if (this.Prototype.__Class != "ThreadPool")
            return
        ThreadPool.f_NORMAL_PRIORITY := JThread.f_NORM_PRIORITY
    }

    initFields_ThreadPool() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_NULL_RUNNABLE := NullRunnable.getInstance_0()
        this.f_threadPoolStrings := ThreadPoolStrings.getInstance_0()
        this.f_threadObjectUtil := ThreadObjectUtil.getInstance_0()
        this.f_isAlive := false
        this.f_taskQueue := BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }
    jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_JObject_0()
        this.initFields_ThreadPool()
        this.f_poolName := l_poolName
        this.f_priority := l_priority
        this.f_numThreads := l_numThreads
        return this
    }
    init_0() {
        if ((!this.f_isAlive)) {
            this.f_isAlive := true
            this.f_taskQueue := BasicArrayListD().jinit_BasicArrayListD_0()
            l_pooledThread := JNull
            l_i := 0
            jforN70726 := true
            while ((jforN70726 ? (jforN70726 := false, true) : (l_i++, true)) && ((l_i < this.f_numThreads))) {
                l_pooledThread := PooledThread().jinit_PooledThread_1(this)
                l_pooledThread.setPriority_1(this.f_priority)
                l_pooledThread.start_0()
            }
        }
    }
    runAPriorityTask_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    runTaskWithPriority_1(l_task) {
        if (true) {
            if ((!this.f_isAlive)) {
                this.init_0()
            }
            if ((l_task != JNull)) {
                l_size := this.f_taskQueue.size_0()
                l_runnable := JNull
                l_lowerPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
                l_index := 0
                jforN71174 := true
                while ((jforN71174 ? (jforN71174 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_runnable := this.f_taskQueue.get_1(l_index)
                    if ((l_runnable.getPriority_0() > l_task.getPriority_0())) {
                        l_lowerPriorityRunnable := l_runnable
                        break
                    }
                }
                if ((JR.eq(l_lowerPriorityRunnable, this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE))) {
                    this.f_taskQueue.add_1(l_task)
                } else {
                    l_index := this.f_taskQueue.indexOf_1(l_lowerPriorityRunnable)
                    this.f_taskQueue.addAt_2(l_index, l_task)
                }
                this.notify_0()
            }
        }
    }
    runTask_1(l_task) {
        if (true) {
            if ((!this.f_isAlive)) {
                this.init_0()
            }
            if ((l_task != JNull)) {
                this.f_taskQueue.add_1(l_task)
                this.notify_0()
            }
        }
    }
    getTask_0() {
        if (true) {
            while ((this.f_taskQueue.size_0() == 0)) {
                if ((!this.f_isAlive)) {
                    return this.f_NULL_RUNNABLE
                }
                this.wait_0()
            }
            l_runnable := this.f_taskQueue.removeAt_1(0)
            return l_runnable
        }
    }
    clear_0() {
        if (true) {
            if (this.f_isAlive) {
                this.f_taskQueue.clear_0()
            }
        }
    }
    close_0() {
        if (true) {
            if (this.f_isAlive) {
                this.f_isAlive := false
                this.f_taskQueue.clear_0()
            }
        }
    }
    join_0() {
        if (true) {
            this.f_isAlive := false
            this.f_taskQueue.clear_0()
            this.notifyAll_0()
        }
    }
    isBusy_0() {
        if ((!this.f_isAlive)) {
            return false
        }
        if ((this.f_taskQueue.size_0() > 0)) {
            return true
        }
        if (this.f_runningTask) {
            return true
        }
        return false
    }
    threadStarted_0() {
    }
    threadStopped_0() {
        if ((this.f_numThreads == 1)) {
            this.f_isAlive := false
            this.f_taskQueue.clear_0()
        }
    }
    startTask_1(l_task) {
    }
    completedTask_1(l_task) {
    }
    createName_0() {
        return StringMaker().jinit_StringMaker_0().append_1(this.f_poolName).append_1(ThreadPool.f_ROOT_NAME).appendint_1((this.f_threadID++)).toString_0()
    }
}


