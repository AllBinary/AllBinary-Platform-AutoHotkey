; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class DemoGameStartupRunnable extends ABRunnable {
    f_logUtil := JNull
    f_demoCanvas := JNull
    static f_TYPE := 4

    initFields_DemoGameStartupRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DemoGameStartupRunnable_1(l_demoCanvas) {
        this.jinit_ABRunnable_0()
        this.initFields_DemoGameStartupRunnable()
        this.f_demoCanvas := l_demoCanvas
        return this
    }
    run_0() {
        try {
            this.setRunning_1(true)
            this.f_demoCanvas.stopGameDemo_0()
            this.f_demoCanvas.create_0()
            this.f_demoCanvas.start_0()
            this.setRunning_1(false)
        } catch Any as jcaughtN81946e {
            jcaughtN81946 := JR.caught(jcaughtN81946e)
            if (JR.instanceOf(jcaughtN81946, "Exception")) {
                l_e := jcaughtN81946
            this.setRunning_1(false)
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
            } else {
                throw jcaughtN81946
            }
        }
    }
    getType_0() {
        return DemoGameStartupRunnable.f_TYPE
    }
}


