; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameCanvasPauseRunnable extends GameRunnable {
    f_logUtil := JNull
    f_allBinaryGameCanvas := JNull

    initFields_GameCanvasPauseRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GameCanvasPauseRunnable_1(l_allBinaryGameCanvas) {
        this.jinit_GameRunnable_0()
        this.initFields_GameCanvasPauseRunnable()
        this.f_allBinaryGameCanvas := l_allBinaryGameCanvas
        return this
    }
    run_0() {
    }
    processLoopSleep_0() {
        try {
            l_features := Features.getInstance_0()
            l_isOpenGL := l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)
            if (l_isOpenGL) {
                this.f_allBinaryGameCanvas.processSleep_0()
            }
        } catch Any as jcaughtN81826e {
            jcaughtN81826 := JR.caught(jcaughtN81826e)
            if (JR.instanceOf(jcaughtN81826, "Exception")) {
                l_e := jcaughtN81826
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN81826
            }
        }
    }
}


