; Generated Code Do Not Modify
; package org.allbinary.game

class NullIntermissionEnableListener extends JObject {
    static jinterfaces := " IntermissionEnableListenerInterface "
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "NullIntermissionEnableListener")
            return
        NullIntermissionEnableListener.f_SINGLETON := NullIntermissionEnableListener().jinit_NullIntermissionEnableListener_0()
    }

    initFields_NullIntermissionEnableListener() {
    }
    static getInstance_0() {
        return NullIntermissionEnableListener.f_SINGLETON
    }
    jinit_NullIntermissionEnableListener_0() {
        this.jinit_JObject_0()
        this.initFields_NullIntermissionEnableListener()
        return this
    }
    notifyIntermission_1(l_enable) {
    }
}


