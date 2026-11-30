; Generated Code Do Not Modify
; package org.allbinary.media.audio

class PlayerComposite extends JObject {
    static jinterfaces := " Controllable Player "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_player := JNull
    f_timeElapsedHelper := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_PlayerComposite() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_timeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_PlayerComposite_2(l_player, l_repeatTime) {
        this.jinit_JObject_0()
        this.initFields_PlayerComposite()
        this.f_player := l_player
        this.f_timeElapsedHelper.f_delay := l_repeatTime
        return this
    }
    addPlayerListener_1(l_playerListener) {
        this.f_player.addPlayerListener_1(l_playerListener)
    }
    removePlayerListener_1(l_playerListener) {
        this.f_player.removePlayerListener_1(l_playerListener)
    }
    close_0() {
        this.f_player.close_0()
    }
    deallocate_0() {
        this.f_player.deallocate_0()
    }
    getContentType_0() {
        return this.f_player.getContentType_0()
    }
    getDuration_0() {
        return this.f_player.getDuration_0()
    }
    getMediaTime_0() {
        return this.f_player.getMediaTime_0()
    }
    prefetch_0() {
        try {
            this.f_player.prefetch_0()
        } catch Any as jcaughtN80452e {
            jcaughtN80452 := JR.caught(jcaughtN80452e)
            if (JR.instanceOf(jcaughtN80452, "Exception")) {
                l_e := jcaughtN80452
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "prefetch", l_e)
            } else {
                throw jcaughtN80452
            }
        }
    }
    realize_0() {
        try {
            this.f_player.realize_0()
        } catch Any as jcaughtN80618e {
            jcaughtN80618 := JR.caught(jcaughtN80618e)
            if (JR.instanceOf(jcaughtN80618, "Exception")) {
                l_e := jcaughtN80618
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "realize", l_e)
            } else {
                throw jcaughtN80618
            }
        }
    }
    getState_0() {
        return this.f_player.getState_0()
    }
    setLoopCount_1(l_count) {
        this.f_player.setLoopCount_1(l_count)
    }
    setMediaTime_1(l_now) {
        try {
            return this.f_player.setMediaTime_1(l_now)
        } catch Any as jcaughtN80928e {
            jcaughtN80928 := JR.caught(jcaughtN80928e)
            if (JR.instanceOf(jcaughtN80928, "Exception")) {
                l_e := jcaughtN80928
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setMediaTime", l_e)
            return JR.i32(-(1))
            } else {
                throw jcaughtN80928
            }
        }
    }
    start_0() {
        try {
            if (this.f_timeElapsedHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
                this.f_player.start_0()
            }
        } catch Any as jcaughtN81185e {
            jcaughtN81185 := JR.caught(jcaughtN81185e)
            if (JR.instanceOf(jcaughtN81185, "Exception")) {
                l_e := jcaughtN81185
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START_METHOD_NAME, l_e)
            } else {
                throw jcaughtN81185
            }
        }
    }
    stop_0() {
        try {
            this.f_player.stop_0()
        } catch Any as jcaughtN81418e {
            jcaughtN81418 := JR.caught(jcaughtN81418e)
            if (JR.instanceOf(jcaughtN81418, "Exception")) {
                l_e := jcaughtN81418
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "stop", l_e)
            } else {
                throw jcaughtN81418
            }
        }
    }
    getControl_1(l_controlType) {
        return this.f_player.getControl_1(l_controlType)
    }
    getControls_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    setVolume_2(l_leftVolume, l_rightVolume) {
        l_controllable2 := (this.f_player)
        l_controllable2.setVolume_2(l_leftVolume, l_rightVolume)
    }
    getPlayerP_0() {
        return this.f_player
    }
}


