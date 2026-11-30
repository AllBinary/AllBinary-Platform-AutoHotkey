; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class DismissTitleProgressBarRunnable extends ProgressRunnable {
    f_logUtil := JNull
    f_ZOOM_OUT_AND_IN := JNull

    initFields_DismissTitleProgressBarRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_ZOOM_OUT_AND_IN := [TransistionTypes.getInstance_0().f_ZOOM_OUT, TransistionTypes.getInstance_0().f_ZOOM_IN]
    }
    jinit_DismissTitleProgressBarRunnable_2(l_midletActivity, l_progressCanvas) {
        this.jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas)
        this.initFields_DismissTitleProgressBarRunnable()
        return this
    }
    run_0() {
        try {
            this.f_midletActivity.onDismissProgress_1(this.f_ZOOM_OUT_AND_IN)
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


