; Generated Code Do Not Modify
; package org.allbinary.system

class Memory extends JObject {

    initFields_Memory() {
    }

    jinit_Memory_0() {
        this.jinit_JObject_0()
        this.initFields_Memory()
        return this
    }
    static getInfo_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_maxUtilizedMemoryAvailable := Runtime.getRuntime_0().maxMemory_0()
        l_memoryUsed := Runtime.getRuntime_0().totalMemory_0()
        l_stringBuffer.append_1("APK Memory: Available: ")
        l_stringBuffer.appendlong_1(l_maxUtilizedMemoryAvailable)
        l_stringBuffer.append_1("/")
        l_stringBuffer.appendlong_1(Runtime.getRuntime_0().maxMemory_0())
        l_stringBuffer.append_1(" Used: ")
        l_stringBuffer.appendlong_1(l_memoryUsed)
        l_stringBuffer.append_1(" Free: ")
        l_stringBuffer.appendlong_1((l_maxUtilizedMemoryAvailable - l_memoryUsed))
        l_stringBuffer.append_1("/")
        l_stringBuffer.appendlong_1((Runtime.getRuntime_0().maxMemory_0() - l_memoryUsed))
        return l_stringBuffer.toString_0()
    }
}


