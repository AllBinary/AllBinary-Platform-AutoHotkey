; Generated Code Do Not Modify
; package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsData extends JObject {
    static f_JVM_STATISTICS := "JVM_STATISTICS_"
    static f_NAME := JNull
    static f_TOTAL_MEMORY_BYTES := JNull
    static f_TOTAL_MEMORY_KILOBYTES := JNull
    static f_TOTAL_MEMORY_MEGABYTES := JNull
    static f_FREE_MEMORY_BYTES := JNull
    static f_FREE_MEMORY_KILOBYTES := JNull
    static f_FREE_MEMORY_MEGABYTES := JNull
    static f_MAX_MEMORY_BYTES := JNull
    static f_MAX_MEMORY_KILOBYTES := JNull
    static f_MAX_MEMORY_MEGABYTES := JNull
    static f_NUMBER_OF_THREADS := JNull

    static __New() {
        if (this.Prototype.__Class != "JvmStatisticsData")
            return
        JvmStatisticsData.f_NAME := (JvmStatisticsData.f_JVM_STATISTICS . "NAME")
        JvmStatisticsData.f_TOTAL_MEMORY_BYTES := (JvmStatisticsData.f_JVM_STATISTICS . "TOTAL_MEMORY_BYTES")
        JvmStatisticsData.f_TOTAL_MEMORY_KILOBYTES := (JvmStatisticsData.f_JVM_STATISTICS . "TOTAL_MEMORY_KILOBYTES")
        JvmStatisticsData.f_TOTAL_MEMORY_MEGABYTES := (JvmStatisticsData.f_JVM_STATISTICS . "TOTAL_MEMORY_MEGABYTES")
        JvmStatisticsData.f_FREE_MEMORY_BYTES := (JvmStatisticsData.f_JVM_STATISTICS . "FREE_MEMORY_BYTES")
        JvmStatisticsData.f_FREE_MEMORY_KILOBYTES := (JvmStatisticsData.f_JVM_STATISTICS . "FREE_MEMORY_KILOBYTES")
        JvmStatisticsData.f_FREE_MEMORY_MEGABYTES := (JvmStatisticsData.f_JVM_STATISTICS . "FREE_MEMORY_MEGABYTES")
        JvmStatisticsData.f_MAX_MEMORY_BYTES := (JvmStatisticsData.f_JVM_STATISTICS . "MAX_MEMORY_BYTES")
        JvmStatisticsData.f_MAX_MEMORY_KILOBYTES := (JvmStatisticsData.f_JVM_STATISTICS . "MAX_MEMORY_KILOBYTES")
        JvmStatisticsData.f_MAX_MEMORY_MEGABYTES := (JvmStatisticsData.f_JVM_STATISTICS . "MAX_MEMORY_MEGABYTES")
        JvmStatisticsData.f_NUMBER_OF_THREADS := (JvmStatisticsData.f_JVM_STATISTICS . "NUMBER_OF_THREADS")
    }

    initFields_JvmStatisticsData() {
    }
    jinit_JvmStatisticsData_0() {
        this.jinit_JObject_0()
        this.initFields_JvmStatisticsData()
        return this
    }
}


