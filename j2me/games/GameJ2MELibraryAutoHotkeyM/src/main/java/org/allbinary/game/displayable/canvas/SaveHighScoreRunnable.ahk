; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class SaveHighScoreRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_progressCanvas := JNull
    f_isLast := false
    f_textBox := JNull

    initFields_SaveHighScoreRunnable() {
        this.f_progressCanvas := ProgressCanvasFactory.getInstance_0()
    }
    jinit_SaveHighScoreRunnable_2(l_isLast, l_textBox) {
        this.jinit_JObject_0()
        this.initFields_SaveHighScoreRunnable()
        this.f_isLast := l_isLast
        this.f_textBox := l_textBox
        return this
    }
    run_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            if (this.f_isLast) {
                this.f_textBox.submit_0()
            } else {
                this.f_textBox.saveHighScore_0()
            }
        } catch Any as jcaughtN82654e {
            jcaughtN82654 := JR.caught(jcaughtN82654e)
            if (JR.instanceOf(jcaughtN82654, "Exception")) {
                l_e := jcaughtN82654
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "run", l_e)
            this.f_progressCanvas.end_0()
            } else {
                throw jcaughtN82654
            }
        }
    }
}


