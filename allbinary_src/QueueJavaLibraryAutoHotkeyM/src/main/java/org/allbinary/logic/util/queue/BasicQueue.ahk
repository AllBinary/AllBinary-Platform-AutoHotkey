; Generated Code Do Not Modify
; package org.allbinary.logic.util.queue

class BasicQueue extends JObject {
    f_queueVector := JNull

    initFields_BasicQueue() {
        this.f_queueVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_BasicQueue_0() {
        this.jinit_JObject_0()
        this.initFields_BasicQueue()
        return this
    }
    offer_1(l_anyType) {
        this.f_queueVector.add_1(l_anyType)
        return true
    }
    remove_1(l_anyType) {
        this.f_queueVector.remove_1(l_anyType)
    }
    removeLast_0() {
        l_anyType := this.f_queueVector.get_1(JR.i32(this.f_queueVector.size_0() - 1))
        this.f_queueVector.remove_1(l_anyType)
        return l_anyType
    }
}


