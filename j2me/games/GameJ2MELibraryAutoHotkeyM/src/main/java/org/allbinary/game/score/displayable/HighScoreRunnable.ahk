; Generated Code Do Not Modify
; package org.allbinary.game.score.displayable

class HighScoreRunnable extends ARunnable {
    f_highScoresCanvas := JNull

    initFields_HighScoreRunnable() {
    }
    jinit_HighScoreRunnable_1(l_highScoresCanvas) {
        this.jinit_ARunnable_0()
        this.initFields_HighScoreRunnable()
        this.f_highScoresCanvas := l_highScoresCanvas
        return this
    }
    run_0() {
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil := LogUtil.getInstance_0()
        l_highScoresCanvas := this.f_highScoresCanvas
        try {
            l_isHTML := J2MEUtil.isHTML_0()
            if ((!l_isHTML)) {
                while ((!l_highScoresCanvas.f_hasPainted)) {
                }
                l_highScoresCanvas.f_hasPainted := false
            }
            l_stringMaker := StringMaker().jinit_StringMaker_0()
            l_systemWrapper := ABSystemWrapper.getInstance_0()
            l_currentTimeMillis := l_systemWrapper.currentTimeMillis_0()
            l_logUtil.putF_3(l_stringMaker.append_1("HighScoresCanvas - Request repaint to be sure: ").appendlong_1(l_currentTimeMillis).toString_0(), this, l_commonStrings.f_RUN)
            l_highScoresCanvas.f_repaintBehavior.onChangeRepaint_1(l_highScoresCanvas)
            if ((!l_isHTML)) {
                while ((!l_highScoresCanvas.f_hasPainted)) {
                }
            }
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            l_logUtil.putF_3(l_stringMaker.append_1("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong_1(l_currentTimeMillis).toString_0(), this, l_commonStrings.f_RUN)
            l_highScoresCanvas.executeUpdate_0()
        } catch Any as jcaughtN78822e {
            jcaughtN78822 := JR.caught(jcaughtN78822e)
            if (JR.instanceOf(jcaughtN78822, "Exception")) {
                l_e := jcaughtN78822
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN78822
            }
        }
    }
}


