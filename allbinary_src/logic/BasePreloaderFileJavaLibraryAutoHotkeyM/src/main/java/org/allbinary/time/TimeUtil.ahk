; Generated Code Do Not Modify
; package org.allbinary.time

class TimeUtil extends JObject {
    static f_instance := JNull
    static f_calendar := JNull

    static __New() {
        if (this.Prototype.__Class != "TimeUtil")
            return
        TimeUtil.f_instance := TimeUtil().jinit_TimeUtil_0()
        TimeUtil.f_calendar := Calendar.getInstance_0()
    }

    initFields_TimeUtil() {
    }

    jinit_TimeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TimeUtil()
        return this
    }
    static getInstance_0() {
        return TimeUtil.f_instance
    }
    setCalendar_5(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString) {
        l_year := l_yearString.intValue_0()
        l_month := l_monthString.intValue_0()
        l_day := l_dayString.intValue_0()
        l_hour := l_hourString.intValue_0()
        l_calendar.set_5(l_year, l_month, l_day, l_hour, 0)
    }
    setCalendarWithTime_7(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString) {
        l_year := l_yearString.intValue_0()
        l_month := l_monthString.intValue_0()
        l_day := l_dayString.intValue_0()
        l_hour := l_hourString.intValue_0()
        l_minute := l_minuteString.intValue_0()
        l_second := l_secondString.intValue_0()
        l_calendar.set_6(l_year, l_month, l_day, l_hour, l_minute, l_second)
    }
    setExpirationCalendar_7(l_calendar, l_yearsString, l_monthsString, l_daysString, l_hoursString, l_minutesString, l_secondsString) {
        l_year := JR.i32(l_calendar.get_1(Calendar.f_YEAR) + l_yearsString.intValue_0())
        l_month := JR.i32(l_calendar.get_1(Calendar.f_MONTH) + l_monthsString.intValue_0())
        l_day := JR.i32(l_calendar.get_1(Calendar.f_DAY_OF_MONTH) + l_daysString.intValue_0())
        l_hour := JR.i32(l_calendar.get_1(Calendar.f_HOUR) + l_hoursString.intValue_0())
        l_minute := JR.i32(l_calendar.get_1(Calendar.f_MINUTE) + l_minutesString.intValue_0())
        l_second := JR.i32(l_calendar.get_1(Calendar.f_SECOND) + l_secondsString.intValue_0())
        l_calendar.set_6(l_year, l_month, l_day, l_hour, l_minute, l_second)
    }
    getTotalTime_6(l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString) {
        l_time := TimeUtil.f_calendar.getTimeInMillis_0()
        this.setExpirationCalendar_7(TimeUtil.f_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString)
        l_timeDelta := TimeUtil.f_calendar.getTimeInMillis_0()
        return (l_timeDelta - l_time)
    }
}


