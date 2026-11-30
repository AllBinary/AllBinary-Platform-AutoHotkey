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
    getTimeBase_0() {
        return (this.f_player).getTimeBase_0()
    }
    setTimeBase_1(l_timeBase) {
        (this.f_player).setTimeBase_1(l_timeBase)
    }
    prefetch_0() {
        try {
            this.f_player.prefetch_0()
        } catch Any as jcaughtN80626e {
            jcaughtN80626 := JR.caught(jcaughtN80626e)
            if (JR.instanceOf(jcaughtN80626, "Exception")) {
                l_e := jcaughtN80626
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "prefetch", l_e)
            } else {
                throw jcaughtN80626
            }
        }
    }
    realize_0() {
        try {
            this.f_player.realize_0()
        } catch Any as jcaughtN80777e {
            jcaughtN80777 := JR.caught(jcaughtN80777e)
            if (JR.instanceOf(jcaughtN80777, "Exception")) {
                l_e := jcaughtN80777
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "realize", l_e)
            } else {
                throw jcaughtN80777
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
        } catch Any as jcaughtN81054e {
            jcaughtN81054 := JR.caught(jcaughtN81054e)
            if (JR.instanceOf(jcaughtN81054, "Exception")) {
                l_e := jcaughtN81054
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setMediaTime", l_e)
            return JR.i32(-(1))
            } else {
                throw jcaughtN81054
            }
        }
    }
    start_0() {
        try {
            if (this.f_timeElapsedHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
                this.f_player.start_0()
            }
        } catch Any as jcaughtN81300e {
            jcaughtN81300 := JR.caught(jcaughtN81300e)
            if (JR.instanceOf(jcaughtN81300, "Exception")) {
                l_e := jcaughtN81300
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START_METHOD_NAME, l_e)
            } else {
                throw jcaughtN81300
            }
        }
    }
    stop_0() {
        try {
            this.f_player.stop_0()
        } catch Any as jcaughtN81522e {
            jcaughtN81522 := JR.caught(jcaughtN81522e)
            if (JR.instanceOf(jcaughtN81522, "Exception")) {
                l_e := jcaughtN81522
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "stop", l_e)
            } else {
                throw jcaughtN81522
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


