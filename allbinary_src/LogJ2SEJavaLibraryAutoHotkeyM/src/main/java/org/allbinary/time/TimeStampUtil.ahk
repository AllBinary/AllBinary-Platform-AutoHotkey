; Generated Code Do Not Modify
; package org.allbinary.time

class TimeStampUtil extends JObject {
    f_simpleDataFormat := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TimeStampUtil")
            return
        TimeStampUtil.f_instance := TimeStampUtil().jinit_TimeStampUtil_0()
    }

    initFields_TimeStampUtil() {
        this.f_simpleDataFormat := SimpleDateFormat().jinit_SimpleDateFormat_1("yyyy-MM-dd HH:mm:ss.SSS")
    }
    static getInstance_0() {
        return TimeStampUtil.f_instance
    }
    jinit_TimeStampUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TimeStampUtil()
        return this
    }
    getAsString_0() {
        l_calendar := Calendar.getInstance_0()
        l_date := l_calendar.getTime_0()
        return this.f_simpleDataFormat.format_1(l_date)
    }
}


