; Generated Code Do Not Modify
; package org.allbinary.business.time

class TimeData extends JObject {
    f_NAME := JNull
    f_START := JNull
    f_END := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TimeData")
            return
        TimeData.f_instance := TimeData().jinit_TimeData_0()
    }

    initFields_TimeData() {
        this.f_NAME := "TIME_NAME"
        this.f_START := "TIME_START"
        this.f_END := "TIME_END"
    }
    static getInstance_0() {
        return TimeData.f_instance
    }
    jinit_TimeData_0() {
        this.jinit_JObject_0()
        this.initFields_TimeData()
        return this
    }
}


