; Generated Code Do Not Modify
; package org.allbinary.logic.communication.java.vm.stats

class JvmStatistics extends JObject {
    f_runtime := JNull

    initFields_JvmStatistics() {
    }
    jinit_JvmStatistics_0() {
        this.jinit_JObject_0()
        this.initFields_JvmStatistics()
        this.f_runtime := Runtime.getRuntime_0()
        return this
    }
    getFreeMemoryBytes_0() {
        return this.f_runtime.freeMemory_0()
    }
    getFreeMemoryKilobytes_0() {
        return JR.ldiv(this.getFreeMemoryBytes_0(), 1024)
    }
    getFreeMemoryMegabytes_0() {
        return JR.ldiv(this.getFreeMemoryKilobytes_0(), 1024)
    }
    getMaxMemoryBytes_0() {
        return this.f_runtime.maxMemory_0()
    }
    getMaxMemoryKilobytes_0() {
        return JR.ldiv(this.getMaxMemoryBytes_0(), 1024)
    }
    getMaxMemoryMegabytes_0() {
        return JR.ldiv(this.getMaxMemoryKilobytes_0(), 1024)
    }
    getTotalMemoryBytes_0() {
        return this.f_runtime.totalMemory_0()
    }
    getTotalMemoryKilobytes_0() {
        return JR.ldiv(this.getTotalMemoryBytes_0(), 1024)
    }
    getTotalMemoryMegabytes_0() {
        return JR.ldiv(this.getTotalMemoryKilobytes_0(), 1024)
    }
    getFreeMemoryBytesLong_0() {
        return this.getFreeMemoryBytes_0()
    }
    getFreeMemoryKilobytesLong_0() {
        return this.getFreeMemoryKilobytes_0()
    }
    getFreeMemoryMegabytesLong_0() {
        return this.getFreeMemoryMegabytes_0()
    }
    getMaxMemoryBytesLong_0() {
        return this.getMaxMemoryBytes_0()
    }
    getMaxMemoryKilobytesLong_0() {
        return this.getMaxMemoryKilobytes_0()
    }
    getMaxMemoryMegabytesLong_0() {
        return this.getMaxMemoryMegabytes_0()
    }
    getTotalMemoryBytesLong_0() {
        return this.getTotalMemoryBytes_0()
    }
    getTotalMemoryKilobytesLong_0() {
        return this.getTotalMemoryKilobytes_0()
    }
    getTotalMemoryMegabytesLong_0() {
        return this.getTotalMemoryMegabytes_0()
    }
    getFreeMemoryBytesString_0() {
        return this.getFreeMemoryBytesLong_0().toString_0()
    }
    getFreeMemoryKilobytesString_0() {
        return this.getFreeMemoryKilobytesLong_0().toString_0()
    }
    getFreeMemoryMegabytesString_0() {
        return this.getFreeMemoryMegabytesLong_0().toString_0()
    }
    getMaxMemoryBytesString_0() {
        return this.getMaxMemoryBytesLong_0().toString_0()
    }
    getMaxMemoryKilobytesString_0() {
        return this.getMaxMemoryKilobytesLong_0().toString_0()
    }
    getMaxMemoryMegabytesString_0() {
        return this.getMaxMemoryMegabytesLong_0().toString_0()
    }
    getTotalMemoryBytesString_0() {
        return this.getTotalMemoryBytesLong_0().toString_0()
    }
    getTotalMemoryKilobytesString_0() {
        return this.getTotalMemoryKilobytesLong_0().toString_0()
    }
    getTotalMemoryMegabytesString_0() {
        return this.getTotalMemoryMegabytesLong_0().toString_0()
    }
    getNumberOfThreads_0() {
        return JThread.activeCount_0()
    }
    getNumberOfThreadsLong_0() {
        return this.getNumberOfThreads_0()
    }
    getNumberOfThreadsString_0() {
        return this.getNumberOfThreadsLong_0().toString_0()
    }
    collectGarbage_0() {
        this.f_runtime.gc_0()
    }
}


