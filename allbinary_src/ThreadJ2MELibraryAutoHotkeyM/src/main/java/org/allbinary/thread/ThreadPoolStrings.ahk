; Generated Code Do Not Modify
; package org.allbinary.thread

class ThreadPoolStrings extends JObject {
    f_ADD_TASK := JNull
    f_START_TASK := JNull
    f_COMPLETE_TASK := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ThreadPoolStrings")
            return
        ThreadPoolStrings.f_instance := ThreadPoolStrings().jinit_ThreadPoolStrings_0()
    }

    initFields_ThreadPoolStrings() {
        this.f_ADD_TASK := "addTask"
        this.f_START_TASK := "Started Task: "
        this.f_COMPLETE_TASK := "Completed Task: "
    }

    jinit_ThreadPoolStrings_0() {
        this.jinit_JObject_0()
        this.initFields_ThreadPoolStrings()
        return this
    }
    static getInstance_0() {
        return ThreadPoolStrings.f_instance
    }
}


