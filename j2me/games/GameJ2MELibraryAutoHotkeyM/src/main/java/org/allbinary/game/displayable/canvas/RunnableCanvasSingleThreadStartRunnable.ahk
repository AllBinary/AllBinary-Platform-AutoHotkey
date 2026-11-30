; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class RunnableCanvasSingleThreadStartRunnable extends GameRunnable {
    f_logUtil := JNull
    f_runnableCanvas := JNull

    initFields_RunnableCanvasSingleThreadStartRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_RunnableCanvasSingleThreadStartRunnable_1(l_demoCanvas) {
        this.jinit_GameRunnable_0()
        this.initFields_RunnableCanvasSingleThreadStartRunnable()
        this.f_runnableCanvas := l_demoCanvas
        return this
    }
    run_0() {
        try {
            this.f_runnableCanvas.run_0()
        } catch Any as jcaughtN76036e {
            jcaughtN76036 := JR.caught(jcaughtN76036e)
            if (JR.instanceOf(jcaughtN76036, "Exception")) {
                l_e := jcaughtN76036
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN76036
            }
        }
    }
    processLoopSleep_0() {
        this.f_runnableCanvas.processLoopSleep_0()
    }
}


