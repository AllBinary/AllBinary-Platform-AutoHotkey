; Generated Code Do Not Modify
; package org.allbinary.midlet

class ExitRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_midlet := JNull
    f_processor := JNull
    f_isProgress := false

    initFields_ExitRunnable() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ExitRunnable_3(l_midlet, l_processor, l_isProgress) {
        this.jinit_JObject_0()
        this.initFields_ExitRunnable()
        this.f_midlet := l_midlet
        this.f_isProgress := l_isProgress
        this.f_processor := l_processor
        return this
    }
    run_0() {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START_RUNNABLE, this, this.f_commonStrings.f_RUN)
            this.f_midlet.destroyAppInRunnable_2(false, this.f_isProgress)
            this.f_midlet.setDisplay_1(NullCanvas.f_NULL_CANVAS)
            this.f_midlet.notifyDestroyed_0()
            this.f_logUtil.putF_3(this.f_commonStrings.f_END_RUNNABLE, this, this.f_commonStrings.f_RUN)
            this.f_processor.process_0()
        } catch Any as jcaughtN75486e {
            jcaughtN75486 := JR.caught(jcaughtN75486e)
            if (JR.instanceOf(jcaughtN75486, "Exception")) {
                l_e := jcaughtN75486
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
            try {
                this.f_processor.process_0()
            } catch Any as jcaughtN75852e {
                jcaughtN75852 := JR.caught(jcaughtN75852e)
                if (JR.instanceOf(jcaughtN75852, "Exception")) {
                    l_e2 := jcaughtN75852
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN75852
                }
            }
            } else {
                throw jcaughtN75486
            }
        }
    }
}


