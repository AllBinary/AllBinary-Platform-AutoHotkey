; Generated Code Do Not Modify
; package org.allbinary.time

class GameTickTimeDelayHelper extends JObject {
    f_timeDelta := 0
    f_startTime := 0
    f_lastStartTime := 0

    initFields_GameTickTimeDelayHelper() {
    }
    jinit_GameTickTimeDelayHelper_1(l_startTime) {
        this.jinit_JObject_0()
        this.initFields_GameTickTimeDelayHelper()
        this.f_startTime := l_startTime
        this.f_lastStartTime := 0
        return this
    }
    setStartTime_0() {
        this.f_startTime := System.currentTimeMillis_0()
        return this.f_startTime
    }
    loop_0() {
        if ((this.f_lastStartTime == Long.f_MIN_VALUE)) {
            this.f_timeDelta := 0
        } else {
            this.f_timeDelta := (System.currentTimeMillis_0() - this.f_lastStartTime)
        }
    }
    getTimeFromStart_0() {
        return (this.f_startTime - this.f_lastStartTime)
    }
}


