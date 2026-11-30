; Generated Code Do Not Modify
; package org.allbinary.thread

class ABRunnable extends JObject {
    static jinterfaces := " RunnableInterface "
    f_running := false

    initFields_ABRunnable() {
        this.f_running := false
    }

    jinit_ABRunnable_0() {
        this.jinit_JObject_0()
        this.initFields_ABRunnable()
        return this
    }
    setThread_1(l_thread) {
    }
    isRunning_0() {
        return this.f_running
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    run_0() {
    }
    getType_0() {
        return JR.i32(-(1))
    }
}


