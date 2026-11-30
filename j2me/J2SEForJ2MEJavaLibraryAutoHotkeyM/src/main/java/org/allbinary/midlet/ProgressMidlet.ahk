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
        } catch Any as jcaughtN71900e {
            jcaughtN71900 := JR.caught(jcaughtN71900e)
            if (JR.instanceOf(jcaughtN71900, "Exception")) {
                l_e := jcaughtN71900
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
            try {
                l_processor.process_0()
            } catch Any as jcaughtN72115e {
                jcaughtN72115 := JR.caught(jcaughtN72115e)
                if (JR.instanceOf(jcaughtN72115, "Exception")) {
                    l_e2 := jcaughtN72115
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
                } else {
                    throw jcaughtN72115
                }
            }
            } else {
                throw jcaughtN71900
            }
        }
    }
}


