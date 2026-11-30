; Generated Code Do Not Modify
; package org.allbinary.midlet

class ProgressMidlet extends AllBinaryMidlet {
    f_logUtil := JNull
    f_abeClientInformation := JNull

    initFields_ProgressMidlet() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ProgressMidlet_1(l_clientInformationFactory) {
        this.jinit_AllBinaryMidlet_0()
        this.initFields_ProgressMidlet()
        this.preInit_0()
        this.f_abeClientInformation := l_clientInformationFactory.getInstance_0()
        return this
    }
    preInit_0() {
    }
    exitProgress_1(l_isProgress) {
        l_processor := MidletExitProcessorFactory.getInstance_0().getExitInstance_1(this)
        try {
            l_primaryThreadPool := PrimaryThreadPool.getInstance_0()
            l_runnable := ExitRunnable().jinit_ExitRunnable_3(this, l_processor, l_isProgress)
            l_primaryThreadPool.runTask_1(l_runnable)
        } catch Any as jcaughtN72726e {
            jcaughtN72726 := JR.caught(jcaughtN72726e)
            if (JR.instanceOf(jcaughtN72726, "Exception")) {
                l_e := jcaughtN72726
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
            try {
                l_processor.process_0()
            } catch Any as jcaughtN72941e {
                jcaughtN72941 := JR.caught(jcaughtN72941e)
                if (JR.instanceOf(jcaughtN72941, "Exception")) {
                    l_e2 := jcaughtN72941
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
                } else {
                    throw jcaughtN72941
                }
            }
            } else {
                throw jcaughtN72726
            }
        }
    }
}


