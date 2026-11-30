; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class TitleProgressBarSetProgressRunnable extends ProgressRunnable {
    f_logUtil := JNull

    initFields_TitleProgressBarSetProgressRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleProgressBarSetProgressRunnable_2(l_midletActivity, l_progressCanvas) {
        this.jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas)
        this.initFields_TitleProgressBarSetProgressRunnable()
        return this
    }
    run_0() {
        try {
            this.f_midletActivity.onSetProgress_2(JR.d2i(this.f_progressCanvas.getValue_0()), this.f_progressCanvas.getText_0())
        } catch Any as jcaughtN79352e {
            jcaughtN79352 := JR.caught(jcaughtN79352e)
            if (JR.instanceOf(jcaughtN79352, "Exception")) {
                l_e := jcaughtN79352
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN79352
            }
        }
    }
}


