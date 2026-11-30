; Generated Code Do Not Modify
; package org.allbinary.midlet

class ProgressMidlet extends AllBinaryMidlet {
    f_abeClientInformation := JNull

    initFields_ProgressMidlet() {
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
        } catch Any as jcaughtN71892e {
            jcaughtN71892 := JR.caught(jcaughtN71892e)
            if (JR.instanceOf(jcaughtN71892, "Exception")) {
                l_e := jcaughtN71892
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
            try {
                l_processor.process_0()
            } catch Any as jcaughtN72107e {
                jcaughtN72107 := JR.caught(jcaughtN72107e)
                if (JR.instanceOf(jcaughtN72107, "Exception")) {
                    l_e2 := jcaughtN72107
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
                } else {
                    throw jcaughtN72107
                }
            }
            } else {
                throw jcaughtN71892
            }
        }
    }
}


