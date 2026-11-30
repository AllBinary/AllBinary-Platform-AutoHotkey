; Generated Code Do Not Modify
; package org.allbinary.time

class TimeTypeUtil extends JObject {
    f_NIGHT := JNull
    f_DAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TimeTypeUtil")
            return
        TimeTypeUtil.f_instance := TimeTypeUtil().jinit_TimeTypeUtil_0()
    }

    initFields_TimeTypeUtil() {
        this.f_NIGHT := "Night"
        this.f_DAY := "Day"
    }

    jinit_TimeTypeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TimeTypeUtil()
        return this
    }
    static getInstance_0() {
        return TimeTypeUtil.f_instance
    }
    isNight_0() {
        l_hoursOfDay := this.getHourOfDay_0()
        return ((l_hoursOfDay < 6) || (l_hoursOfDay > 18))
    }
    getHourOfDay_0() {
        l_calendar := Calendar.getInstance_0()
        return l_calendar.get_1(Calendar.f_HOUR_OF_DAY)
    }
    getNightOrDay_0() {
        return (this.isNight_0() ? this.f_NIGHT : this.f_DAY)
    }
    getHourOfDay_1(l_timeInMillis) {
        l_calendar := Calendar.getInstance_0()
        l_calendar.setTimeInMillis_1(l_timeInMillis)
        return l_calendar.get_1(Calendar.f_HOUR_OF_DAY)
    }
    isNight_1(l_timeInMillis) {
        l_hoursOfDay := this.getHourOfDay_1(l_timeInMillis)
        return ((l_hoursOfDay < 6) || (l_hoursOfDay > 18))
    }
    getNightOrDay_1(l_timeInMillis) {
        return (this.isNight_1(l_timeInMillis) ? this.f_NIGHT : this.f_DAY)
    }
}


