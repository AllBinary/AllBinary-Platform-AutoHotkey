; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasRunnable extends GameRunnable {
    f_logUtil := JNull
    f_gameTickDisplayInfoSingleton := JNull
    f_allBinaryGameCanvas := JNull
    f_gameTickTimeDelayHelper := JNull

    initFields_GameCanvasRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
    }
    jinit_GameCanvasRunnable_1(l_allBinaryGameCanvas) {
        this.jinit_GameRunnable_0()
        this.initFields_GameCanvasRunnable()
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
        return this
    }
    run_0() {
        try {
            this.f_allBinaryGameCanvas.getLoopTimeHelperP_0().setStartTime_1(this.f_gameTickTimeDelayHelper.setStartTime_0())
            this.f_gameTickDisplayInfoSingleton.update_0()
            this.f_allBinaryGameCanvas.processGame_0()
        } catch Any as jcaughtN81669e {
            jcaughtN81669 := JR.caught(jcaughtN81669e)
            if (JR.instanceOf(jcaughtN81669, "Exception")) {
                l_e := jcaughtN81669
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN81669
            }
        }
    }
    processLoopSleep_0() {
        this.f_allBinaryGameCanvas.processLoopSleep_0()
    }
}


