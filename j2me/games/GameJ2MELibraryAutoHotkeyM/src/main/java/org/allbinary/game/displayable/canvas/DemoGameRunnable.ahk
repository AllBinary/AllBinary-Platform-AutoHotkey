; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoGameRunnable extends GameRunnable {
    f_logUtil := JNull
    f_demoCanvas := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_DemoGameRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_DemoGameRunnable_1(l_demoCanvas) {
        this.jinit_GameRunnable_0()
        this.initFields_DemoGameRunnable()
        this.f_demoCanvas := l_demoCanvas
        return this
    }
    run_0() {
        try {
            this.f_demoCanvas.getLoopTimeHelperP_0().setStartTime_1(this.f_gameTickTimeDelayHelper.setStartTime_0())
            this.f_demoCanvas.processGame_0()
        } catch Any as jcaughtN82125e {
            jcaughtN82125 := JR.caught(jcaughtN82125e)
            if (JR.instanceOf(jcaughtN82125, "Exception")) {
                l_e := jcaughtN82125
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN82125
            }
        }
    }
    processLoopSleep_0() {
        this.f_demoCanvas.processLoopSleep_0()
    }
}


