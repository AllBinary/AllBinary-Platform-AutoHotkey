; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class ShowTitleProgressBarRunnable extends ProgressRunnable {
    f_logUtil := JNull
    f_FADE_IN_HALF := JNull

    initFields_ShowTitleProgressBarRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_FADE_IN_HALF := [TransistionTypes.getInstance_0().f_FADE_IN_TO_HALF_ALPHA, TransistionTypes.getInstance_0().f_FADE_IN_FROM_HALF_ALPHA]
    }
    jinit_ShowTitleProgressBarRunnable_2(l_midletActivity, l_progressCanvas) {
        this.jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas)
        this.initFields_ShowTitleProgressBarRunnable()
        return this
    }
    run_0() {
        try {
            this.f_midletActivity.onShowProgress_2(false, this.f_FADE_IN_HALF)
        } catch Any as jcaughtN79541e {
            jcaughtN79541 := JR.caught(jcaughtN79541e)
            if (JR.instanceOf(jcaughtN79541, "Exception")) {
                l_e := jcaughtN79541
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN79541
            }
        }
    }
}


