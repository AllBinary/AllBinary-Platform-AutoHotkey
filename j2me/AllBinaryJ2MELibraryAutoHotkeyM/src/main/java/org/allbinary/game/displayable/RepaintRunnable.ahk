; Generated Code Do Not Modify
; package org.allbinary.game.displayable

class RepaintRunnable extends ARunnable {
    f_canvas := JNull

    initFields_RepaintRunnable() {
    }
    jinit_RepaintRunnable_1(l_canvas) {
        this.jinit_ARunnable_0()
        this.initFields_RepaintRunnable()
        this.f_canvas := l_canvas
        return this
    }
    run_0() {
        try {
            this.f_canvas.repaint_0()
            DisplayInfoSingleton.getInstance_0().process_0()
        } catch Any as jcaughtN74555e {
            jcaughtN74555 := JR.caught(jcaughtN74555e)
            if (JR.instanceOf(jcaughtN74555, "Exception")) {
                l_e := jcaughtN74555
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN74555
            }
        }
    }
}


