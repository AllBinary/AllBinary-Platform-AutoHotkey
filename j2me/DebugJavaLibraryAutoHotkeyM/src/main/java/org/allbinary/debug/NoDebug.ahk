; Generated Code Do Not Modify
; package org.allbinary.debug

class NoDebug extends JObject {
    static jinterfaces := " DebugInterface "
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NoDebug")
            return
        NoDebug.f_SINGLETON := NoDebug().jinit_NoDebug_0()
    }

    initFields_NoDebug() {
    }

    jinit_NoDebug_0() {
        this.jinit_JObject_0()
        this.initFields_NoDebug()
        return this
    }
    static getInstance_0() {
        return NoDebug.f_SINGLETON
    }
    start_0() {
    }
    stop_0() {
    }
    getMaxTime_0() {
        return 10000
    }
    getStartTime_0() {
        return 0
    }
    isRunning_0() {
        return false
    }
}


