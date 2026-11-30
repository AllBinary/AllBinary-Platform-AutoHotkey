; Generated Code Do Not Modify
; package org.allbinary.thread

class PooledThread extends JThread {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_threadObjectUtil := JNull
    f_threadPool := JNull
    f_INTERRUPT_EXCEPTION := JNull

    initFields_PooledThread() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_threadObjectUtil := ThreadObjectUtil.getInstance_0()
        this.f_INTERRUPT_EXCEPTION := "Exit InterruptedException"
    }
    jinit_PooledThread_1(l_threadPool) {
        this.jinit_JThread_1(l_threadPool.createName_0())
        this.initFields_PooledThread()
        this.f_logUtil.putF_3(this.f_commonStrings.f_CONSTRUCTOR, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_threadPool := l_threadPool
        return this
    }
    run_0() {
        this.f_threadPool.threadStarted_0()
        while (true) {
            l_task2 := this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE
            try {
                l_task2 := this.f_threadPool.getTask_0()
                this.f_threadPool.f_runningTask := true
                this.f_threadPool.startTask_1(l_task2)
            } catch Any as jcaughtN70019e {
                jcaughtN70019 := JR.caught(jcaughtN70019e)
                if (JR.instanceOf(jcaughtN70019, "InterruptedException")) {
                    l_ex := jcaughtN70019
                l_logUtil := LogUtil.getInstance_0()
                l_logUtil.putF_3(this.f_INTERRUPT_EXCEPTION, this, this.f_commonStrings.f_RUN)
                break
                } else {
                    throw jcaughtN70019
                }
            }
            if ((JR.eq(l_task2, this.f_threadObjectUtil.f_NULL_PRIORITY_RUNNABLE))) {
                break
            }
            try {
                l_task2.run_0()
                this.f_threadPool.completedTask_1(l_task2)
                this.f_threadPool.f_runningTask := false
            } catch Any as jcaughtN70322e {
                jcaughtN70322 := JR.caught(jcaughtN70322e)
                if (JR.instanceOf(jcaughtN70322, "Exception")) {
                    l_e := jcaughtN70322
                l_logUtil := LogUtil.getInstance_0()
                l_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_EXCEPTION_LABEL).append_1(StringUtil.getInstance_0().toString_1(l_task2)).toString_0(), this, this.f_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN70322
                }
            }
        }
        this.f_threadPool.threadStopped_0()
    }
}


