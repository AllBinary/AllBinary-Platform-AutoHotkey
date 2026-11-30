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
        l_stringBuffer.append_1("Memory: Free: ")
        l_stringBuffer.appendlong_1(Runtime.getRuntime_0().freeMemory_0())
        l_stringBuffer.append_1(" Max: ")
        l_stringBuffer.appendlong_1(Runtime.getRuntime_0().maxMemory_0())
        l_stringBuffer.append_1(" Total: ")
        l_stringBuffer.appendlong_1(Runtime.getRuntime_0().totalMemory_0())
        return l_stringBuffer.toString_0()
    }
}


