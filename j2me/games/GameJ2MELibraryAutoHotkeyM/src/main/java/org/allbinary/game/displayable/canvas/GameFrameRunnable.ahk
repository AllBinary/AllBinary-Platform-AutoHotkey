; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameFrameRunnable extends GameRunnable {
    f_logUtil := JNull
    f_gameTickDisplayInfoSingleton := JNull
    f_allBinaryGameCanvas := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_GameFrameRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_GameFrameRunnable_1(l_allBinaryGameCanvas) {
        this.jinit_GameRunnable_0()
        this.initFields_GameFrameRunnable()
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
        return this
    }
    run_0() {
        try {
            l_allBinaryGameCanvas := this.f_allBinaryGameCanvas
            l_allBinaryGameCanvas.getLoopTimeHelperP_0().setStartTime_1(this.f_gameTickTimeDelayHelper.setStartTime_0())
            this.f_gameTickDisplayInfoSingleton.update_0()
            l_allBinaryGameCanvas.processGame_0()
            if (((!l_allBinaryGameCanvas.isRunning_0()) || l_allBinaryGameCanvas.isPaused_0())) {
                l_allBinaryGameCanvas.notifyDonePainting_0()
            }
        } catch Any as jcaughtN81706e {
            jcaughtN81706 := JR.caught(jcaughtN81706e)
            if (JR.instanceOf(jcaughtN81706, "Exception")) {
                l_e := jcaughtN81706
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN81706
            }
        }
    }
}


