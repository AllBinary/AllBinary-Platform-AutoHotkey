; Generated Code Do Not Modify
; package org.allbinary.time

class TimeDelayHelper extends JObject {
    f_startTime := 0
    f_elapsedTimeAtPause := 0
    f_delay := 0

    initFields_TimeDelayHelper() {
        this.f_startTime := JR.i32(-(1))
        this.f_elapsedTimeAtPause := Long.f_MIN_VALUE
    }
    jinit_TimeDelayHelper_1(l_delay) {
        this.jinit_JObject_0()
        this.initFields_TimeDelayHelper()
        this.f_delay := l_delay
        this.setStartTimeTNT_0()
        return this
    }
    isTimeTNT_0() {
        l_currentTime := System.currentTimeMillis_0()
        if (((l_currentTime - this.f_startTime) > this.f_delay)) {
            this.f_startTime := l_currentTime
            return true
        }
        return false
    }
    isTimeSinceTNT_1(l_delay) {
        l_currentTime := System.currentTimeMillis_0()
        if (((l_currentTime - this.f_startTime) > l_delay)) {
            this.f_startTime := l_currentTime
            return true
        }
        return false
    }
    isTime_1(l_currentTime) {
        if (((l_currentTime - this.f_startTime) > this.f_delay)) {
            this.f_startTime := l_currentTime
            return true
        }
        return false
    }
    isTimeWithoutReset_1(l_currentTime) {
        if (((l_currentTime - this.f_startTime) > this.f_delay)) {
            return true
        }
        return false
    }
    isTimeSince_2(l_delay, l_currentTime) {
        if (((l_currentTime - this.f_startTime) > this.f_delay)) {
            this.f_startTime := l_currentTime
            return true
        }
        return false
    }
    getElapsedTNT_0() {
        return (System.currentTimeMillis_0() - this.f_startTime)
    }
    getElapsed_1(l_currentTime) {
        return (l_currentTime - this.f_startTime)
    }
    isElapsed_2(l_currentTime, l_time) {
        if ((this.getElapsed_1(l_currentTime) > l_time)) {
            return true
        } else {
            return false
        }
    }
    isElapsedTNT_1(l_time) {
        if ((this.getElapsedTNT_0() > l_time)) {
            return true
        } else {
            return false
        }
    }
    setStartTime_1(l_startTime) {
        this.f_startTime := l_startTime
    }
    getStartTime_0() {
        return this.f_startTime
    }
    setStartTimeTNT_0() {
        this.f_startTime := System.currentTimeMillis_0()
    }
    pause_0() {
        this.f_elapsedTimeAtPause := this.getElapsedTNT_0()
        this.f_startTime := Long.f_MAX_VALUE
    }
    resume_0() {
        if ((this.f_elapsedTimeAtPause != Long.f_MIN_VALUE)) {
            this.f_startTime := (System.currentTimeMillis_0() + this.f_elapsedTimeAtPause)
            this.f_elapsedTimeAtPause := Long.f_MIN_VALUE
            this.setStartTimeTNT_0()
            return true
        }
        return false
    }
    toStringAt_1(l_currentTime) {
        l_elapsed := this.getElapsed_1(l_currentTime)
        if ((l_elapsed > 0)) {
            l_commonLabels := CommonLabels.getInstance_0()
            l_elapsedAsString := Long.toString_1(l_elapsed)
            return StringMaker().jinit_StringMaker_0().append_1(l_commonLabels.f_START).appendlong_1(this.f_startTime).append_1(l_commonLabels.f_CURRENT).appendlong_1(l_currentTime).append_1(l_commonLabels.f_ELAPSED).append_1(l_elapsedAsString).toString_0()
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
    toString_0() {
        l_currentTime := System.currentTimeMillis_0()
        l_elapsed := this.getElapsed_1(l_currentTime)
        if ((l_elapsed > 0)) {
            l_commonLabels := CommonLabels.getInstance_0()
            l_elapsedAsString := Long.toString_1(l_elapsed)
            return StringMaker().jinit_StringMaker_0().append_1(l_commonLabels.f_START).appendlong_1(this.f_startTime).append_1(l_commonLabels.f_CURRENT).appendlong_1(l_currentTime).append_1(l_commonLabels.f_ELAPSED).append_1(l_elapsedAsString).toString_0()
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
}


