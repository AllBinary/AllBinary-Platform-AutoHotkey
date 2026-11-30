; Generated Code Do Not Modify
; package org.allbinary.graphics.canvas.transition.progress

class TitleProgressBarPortionSetProgressRunnable extends ProgressRunnable {
    f_logUtil := JNull

    initFields_TitleProgressBarPortionSetProgressRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleProgressBarPortionSetProgressRunnable_2(l_midletActivity, l_progressCanvas) {
        this.jinit_ProgressRunnable_2(l_midletActivity, l_progressCanvas)
        this.initFields_TitleProgressBarPortionSetProgressRunnable()
        return this
    }
    run_0() {
        try {
            l_progressCanvas := this.f_progressCanvas
            this.f_midletActivity.onSetProgress_2(JR.d2i((JR.f32(this.f_progressCanvas.getValue_0() + JR.f32(JR.fdiv(this.f_progressCanvas.getMaxValue_0(), JR.f32(l_progressCanvas.getPortion_0())))))), this.f_progressCanvas.getText_0())
        } catch Any as jcaughtN80442e {
            jcaughtN80442 := JR.caught(jcaughtN80442e)
            if (JR.instanceOf(jcaughtN80442, "Exception")) {
                l_e := jcaughtN80442
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN80442
            }
        }
    }
}


