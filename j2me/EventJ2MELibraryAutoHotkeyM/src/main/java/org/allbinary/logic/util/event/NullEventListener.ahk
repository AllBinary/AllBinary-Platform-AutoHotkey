; Generated Code Do Not Modify
; package org.allbinary.logic.util.event

class NullEventListener extends JObject {
    static jinterfaces := " EventListenerInterface "
    static f_NULL_EVENT_LISTENER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullEventListener")
            return
        NullEventListener.f_NULL_EVENT_LISTENER := NullEventListener().jinit_NullEventListener_0()
    }

    initFields_NullEventListener() {
    }

    jinit_NullEventListener_0() {
        this.jinit_JObject_0()
        this.initFields_NullEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
    }
}


