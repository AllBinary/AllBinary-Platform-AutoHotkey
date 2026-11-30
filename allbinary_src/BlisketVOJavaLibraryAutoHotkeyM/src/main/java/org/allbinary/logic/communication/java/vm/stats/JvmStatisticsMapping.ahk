; Generated Code Do Not Modify
; package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsMapping extends JvmStatistics {
    static jinterfaces := " TableMappingInterface "

    initFields_JvmStatisticsMapping() {
    }
    jinit_JvmStatisticsMapping_0() {
        this.jinit_JvmStatistics_0()
        this.initFields_JvmStatisticsMapping()
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(JvmStatisticsData.f_FREE_MEMORY_BYTES, this.getFreeMemoryBytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_FREE_MEMORY_KILOBYTES, this.getFreeMemoryKilobytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_FREE_MEMORY_MEGABYTES, this.getFreeMemoryMegabytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_MAX_MEMORY_BYTES, this.getMaxMemoryBytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_MAX_MEMORY_KILOBYTES, this.getMaxMemoryKilobytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_MAX_MEMORY_MEGABYTES, this.getMaxMemoryMegabytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_NUMBER_OF_THREADS, this.getNumberOfThreadsString_0())
        l_hashMap.put_2(JvmStatisticsData.f_TOTAL_MEMORY_BYTES, this.getTotalMemoryBytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_TOTAL_MEMORY_KILOBYTES, this.getTotalMemoryKilobytesString_0())
        l_hashMap.put_2(JvmStatisticsData.f_TOTAL_MEMORY_MEGABYTES, this.getTotalMemoryMegabytesString_0())
        return l_hashMap
    }
    getKey_0() {
        return JvmStatisticsData.f_NAME
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.getFreeMemoryBytesString_0())
        l_vector.add_1(this.getFreeMemoryKilobytesString_0())
        l_vector.add_1(this.getFreeMemoryMegabytesString_0())
        l_vector.add_1(this.getMaxMemoryBytesString_0())
        l_vector.add_1(this.getMaxMemoryKilobytesString_0())
        l_vector.add_1(this.getMaxMemoryMegabytesString_0())
        l_vector.add_1(this.getNumberOfThreadsString_0())
        l_vector.add_1(this.getTotalMemoryBytesString_0())
        l_vector.add_1(this.getTotalMemoryKilobytesString_0())
        l_vector.add_1(this.getTotalMemoryMegabytesString_0())
        return l_vector
    }
}


