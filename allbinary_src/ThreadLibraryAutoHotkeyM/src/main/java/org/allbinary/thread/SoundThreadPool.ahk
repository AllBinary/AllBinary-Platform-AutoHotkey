; Generated Code Do Not Modify
; package org.allbinary.thread

class SoundThreadPool extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SoundThreadPool")
            return
        SoundThreadPool.f_instance := ThreadPool().jinit_ThreadPool_3("Sound", 1, ThreadPool.f_NORMAL_PRIORITY)
    }

    initFields_SoundThreadPool() {
    }

    jinit_SoundThreadPool_0() {
        this.jinit_JObject_0()
        this.initFields_SoundThreadPool()
        return this
    }
    static getInstance_0() {
        return SoundThreadPool.f_instance
    }
}


