; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadPool extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_NULL_RUNNABLE := JNull
    f_threadPoolStrings := JNull
    f_threadObjectUtil := JNull
    f_isAlive := false
    f_taskQueue := JNull
    f_numThreads := 0
    f_runningTask := false
    f_currentPriorityRunnable := JNull
    static f_NORMAL_PRIORITY := 5

    initFields_ThreadPool() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_NULL_RUNNABLE := NullRunnable.getInstance_0()
        this.f_threadPoolStrings := ThreadPoolStrings.getInstance_0()
        this.f_threadObjectUtil := ThreadObjectUtil.getInstance_0()
        this.f_taskQueue := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_currentPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
    }
    jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_JObject_0()
        this.initFields_ThreadPool()
        return this
    }
    runAPriorityTask_0() {
        if ((!this.f_currentPriorityRunnable.isDone_0())) {
            this.f_currentPriorityRunnable.run_0()
        } else {
            l_runnable := this.getTask_0()
            if ((JR.eq(l_runnable, this.f_NULL_RUNNABLE))) {
                return
            }
            this.f_currentPriorityRunnable := l_runnable
            if ((!((JR.eq(this.f_currentPriorityRunnable, this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE))))) {
                this.f_currentPriorityRunnable.reset_0()
                this.f_currentPriorityRunnable.run_0()
            }
        }
    }
    runATask_0() {
        l_runnable := this.getTask_0()
        if ((l_runnable != JNull)) {
            l_runnable.run_0()
        }
    }
    init_0() {
        if ((!this.f_isAlive)) {
            this.f_isAlive := true
            this.f_taskQueue := BasicArrayListD().jinit_BasicArrayListD_0()
        }
    }
    runTaskWithPriority_1(l_task) {
        if ((!this.f_isAlive)) {
            this.init_0()
        }
        if ((l_task != JNull)) {
            l_size := this.f_taskQueue.size_0()
            l_runnable := JNull
            l_lowerPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
            l_index := 0
            jforN69289 := true
            while ((jforN69289 ? (jforN69289 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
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
        }
    }
    runTask_1(l_task) {
        if ((!this.f_isAlive)) {
            this.init_0()
        }
        if ((l_task != JNull)) {
            this.f_taskQueue.add_1(l_task)
        }
    }
    getTask_0() {
        if (this.f_taskQueue.isEmpty_0()) {
            return this.f_NULL_RUNNABLE
        }
        return this.f_taskQueue.removeAt_1(0)
    }
    clear_0() {
        this.f_taskQueue.clear_0()
    }
    close_0() {
        if (this.f_isAlive) {
            this.f_isAlive := false
            this.f_taskQueue.clear_0()
            this.f_currentPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
        }
    }
    join_0() {
        this.f_isAlive := false
        this.f_taskQueue.clear_0()
        this.f_currentPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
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
            this.f_currentPriorityRunnable := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
        }
    }
    startTask_1(l_task) {
    }
    completedTask_1(l_task) {
    }
}


