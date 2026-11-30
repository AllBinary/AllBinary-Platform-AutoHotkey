; Generated Code Do Not Modify
; package org.allbinary.game.health

class NullHealthListener extends JObject {
    static jinterfaces := " HealthListenerInterface "
    static f_NULL_HEALTH_LISTENER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullHealthListener")
            return
        NullHealthListener.f_NULL_HEALTH_LISTENER := NullHealthListener().jinit_NullHealthListener_0()
    }

    initFields_NullHealthListener() {
    }

    jinit_NullHealthListener_0() {
        this.jinit_JObject_0()
        this.initFields_NullHealthListener()
        return this
    }
    onHealthChange_0() {
    }
}


