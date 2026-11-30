; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.queue

class EmailQueueFactory extends JObject {
    static f_emailQueueInterface := JNull

    static __New() {
        if (this.Prototype.__Class != "EmailQueueFactory")
            return
        EmailQueueFactory.f_emailQueueInterface := BasicEmailQueue.getInstance_0()
    }

    initFields_EmailQueueFactory() {
    }
    jinit_EmailQueueFactory_0() {
        this.jinit_JObject_0()
        this.initFields_EmailQueueFactory()
        return this
    }
    static getInstance_0() {
        return EmailQueueFactory.f_emailQueueInterface
    }
}


