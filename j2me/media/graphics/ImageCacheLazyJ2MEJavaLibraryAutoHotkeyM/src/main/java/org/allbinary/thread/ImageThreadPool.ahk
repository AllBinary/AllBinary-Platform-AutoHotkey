; Generated Code Do Not Modify
; package org.allbinary.thread

class ImageThreadPool extends ThreadPool {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageThreadPool")
            return
        ImageThreadPool.f_instance := ImageThreadPool().jinit_ImageThreadPool_3("ImageLoader", 1, ThreadPool.f_NORMAL_PRIORITY)
    }

    initFields_ImageThreadPool() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImageThreadPool.f_instance
    }
    jinit_ImageThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_ThreadPool_3(l_poolName, l_numThreads, l_priority)
        this.initFields_ImageThreadPool()
        return this
    }
    runTask_1(l_task) {
        super.runTask_1(l_task)
    }
    startTask_1(l_task) {
    }
    completedTask_1(l_task) {
    }
}


