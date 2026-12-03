; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.queue

class BasicEmailQueue extends BasicQueue {
    static jinterfaces := " EmailQueueInterface "
    f_logUtil := JNull
    static f_instance := JNull
    static f_basicEmailQueue := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicEmailQueue")
            return
        BasicEmailQueue.f_instance := BasicEmailQueue().jinit_BasicEmailQueue_0()
    }

    initFields_BasicEmailQueue() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicEmailQueue_0() {
        this.jinit_BasicQueue_0()
        this.initFields_BasicEmailQueue()
        return this
    }
    static getInstance_0() {
        if ((BasicEmailQueue.f_basicEmailQueue == JNull)) {
            BasicEmailQueue.f_basicEmailQueue := BasicEmailQueue().jinit_BasicEmailQueue_0()
        }
        return BasicEmailQueue.f_basicEmailQueue
    }
    offer_1_EmailInterface(l_emailInterface) {
        this.offer_1(l_emailInterface)
        this.post_1(l_emailInterface)
        return true
    }
    remove_1_EmailInterface(l_emailInterface) {
        this.remove_1(l_emailInterface)
    }
    remove_0() {
        return JNull
    }
    post_1(l_emailInterface) {
        if (this.send_1(l_emailInterface)) {
            this.remove_1(l_emailInterface)
            this.processAllUnsent_0()
        }
    }
    processAllUnsent_0() {
        l_size := this.f_queueVector.size_0()
        l_index := 0
        jforN69115 := true
        while ((jforN69115 ? (jforN69115 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_emailInterface := this.f_queueVector.get_1(l_index)
            if (this.send_1(l_emailInterface)) {
                this.remove_1(l_emailInterface)
                this.processAllUnsent_0()
            }
        }
    }
    send_1(l_emailInterface) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3(("Sending: " . l_emailInterface.log_0()), this, "send")
            }
            Transport.send_1(l_emailInterface.getMimeMessage_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.putF_3(("Email Send Debug: " . l_emailInterface.getDebugInfo_0()), this, "send")
            }
            return true
        } catch Any as jcaughtN69374e {
            jcaughtN69374 := JR.caught(jcaughtN69374e)
            if (JR.instanceOf(jcaughtN69374, "Exception")) {
                l_e := jcaughtN69374
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
                this.f_logUtil.put_4(("Failed Email Send Debug: " . l_emailInterface.getDebugInfo_0()), this, "send", l_e)
            }
            return false
            } else {
                throw jcaughtN69374
            }
        }
    }
    offer_1_Any(a1) {
        return JR.superCall(BasicQueue, this, "offer_1", "offer_1", a1)
    }
    offer_1(a1) {
        if (JR.isA(a1, "EmailInterface"))
            return this.offer_1_EmailInterface(a1)
        return this.offer_1_Any(a1)
    }
    remove_1_Any(a1) {
        return JR.superCall(BasicQueue, this, "remove_1", "remove_1", a1)
    }
    remove_1(a1) {
        if (JR.isA(a1, "EmailInterface"))
            return this.remove_1_EmailInterface(a1)
        return this.remove_1_Any(a1)
    }
}


