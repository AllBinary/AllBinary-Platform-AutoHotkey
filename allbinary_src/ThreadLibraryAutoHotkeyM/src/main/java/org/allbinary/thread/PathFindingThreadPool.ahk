; Generated Code Do Not Modify
; package org.allbinary.thread

class PathFindingThreadPool extends ThreadPool {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PathFindingThreadPool")
            return
        PathFindingThreadPool.f_instance := PathFindingThreadPool().jinit_PathFindingThreadPool_3("PathFinding", 1, 1)
    }

    initFields_PathFindingThreadPool() {
    }
    static getInstance_0() {
        return PathFindingThreadPool.f_instance
    }
    jinit_PathFindingThreadPool_3(l_poolName, l_numThreads, l_priority) {
        this.jinit_ThreadPool_3(l_poolName, l_numThreads, ThreadPool.f_NORMAL_PRIORITY)
        this.initFields_PathFindingThreadPool()
        return this
    }
    runTaskWithPriority_1(l_task) {
        super.runTaskWithPriority_1(l_task)
    }
    runTask_1(l_task) {
        super.runTask_1(l_task)
    }
    startTask_1(l_task) {
    }
    completedTask_1(l_task) {
    }
}


