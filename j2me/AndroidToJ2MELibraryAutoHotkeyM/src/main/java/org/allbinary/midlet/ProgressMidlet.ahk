; Generated Code Do Not Modify
; package org.allbinary.midlet

class ProgressMidlet extends AllBinaryMidlet {
    f_abeClientInformation := JNull

    initFields_ProgressMidlet() {
    }
    jinit_ProgressMidlet_1(l_clientInformationFactory) {
        this.jinit_AllBinaryMidlet_0()
        this.initFields_ProgressMidlet()
        Globals.getInstance_0().init_2(TsUtil.getInstance_0().getClassClassLoader_1(this), StringUtil.getInstance_0().f_EMPTY_STRING)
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
        } catch Any as jcaughtN72306e {
            jcaughtN72306 := JR.caught(jcaughtN72306e)
            if (JR.instanceOf(jcaughtN72306, "Exception")) {
                l_e := jcaughtN72306
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
            try {
                l_processor.process_0()
            } catch Any as jcaughtN72539e {
                jcaughtN72539 := JR.caught(jcaughtN72539e)
                if (JR.instanceOf(jcaughtN72539, "Exception")) {
                    l_e2 := jcaughtN72539
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "exit", l_e)
                } else {
                    throw jcaughtN72539
                }
            }
            } else {
                throw jcaughtN72306
            }
        }
    }
}


