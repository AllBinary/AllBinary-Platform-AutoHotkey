; Generated Code Do Not Modify
; package org.allbinary.debug

class AndroidDebug extends JObject {
    static jinterfaces := " DebugInterface "
    f_startTime := 0
    f_running := false
    f_bufferSize := 0

    initFields_AndroidDebug() {
        this.f_startTime := Long.f_MAX_VALUE
        this.f_running := false
        this.f_bufferSize := JR.i32(JR.i32(32 * 1024) * 1024)
    }

    jinit_AndroidDebug_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidDebug()
        return this
    }
    start_0() {
        this.setStartTime_1(System.currentTimeMillis_0())
        Debug.startMethodTracing_2("trace", this.f_bufferSize)
        this.setRunning_1(true)
    }
    stop_0() {
        this.f_startTime := Long.f_MAX_VALUE
        Debug.stopMethodTracing_0()
        this.setRunning_1(false)
    }
    getMaxTime_0() {
        return 120000
    }
    setStartTime_1(l_startTime) {
        this.f_startTime := l_startTime
    }
    getStartTime_0() {
        return this.f_startTime
    }
    setRunning_1(l_running) {
        this.f_running := l_running
    }
    isRunning_0() {
        return this.f_running
    }
}


