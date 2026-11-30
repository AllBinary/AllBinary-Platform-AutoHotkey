; Generated Code Do Not Modify
; package org.allbinary.logic.util.event

class EventStrings extends JObject {
    f_PERFORMANCE_MESSAGE := JNull
    f_TOTAL_LISTENERS := JNull
    f_LISTENER_LABEL := JNull
    f_FIRE_EVENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EventStrings")
            return
        EventStrings.f_instance := EventStrings().jinit_EventStrings_0()
    }

    initFields_EventStrings() {
        this.f_PERFORMANCE_MESSAGE := "Use Custom onEvent Methods for needed optimization"
        this.f_TOTAL_LISTENERS := "Total Listeners: "
        this.f_LISTENER_LABEL := " Listener: "
        this.f_FIRE_EVENT := "fireEvent"
    }

    jinit_EventStrings_0() {
        this.jinit_JObject_0()
        this.initFields_EventStrings()
        return this
    }
    static getInstance_0() {
        return EventStrings.f_instance
    }
}


