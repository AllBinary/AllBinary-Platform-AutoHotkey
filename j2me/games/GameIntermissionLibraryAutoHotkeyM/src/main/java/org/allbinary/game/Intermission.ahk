; Generated Code Do Not Modify
; package org.allbinary.game

class Intermission extends JObject {
    static jinterfaces := " IntermissionInterface "
    f_enabled := false
    f_timeElapsedHelper := JNull
    f_intermissionEnableListener := JNull

    initFields_Intermission() {
        this.f_timeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_intermissionEnableListener := NullIntermissionEnableListener.getInstance_0()
    }
    jinit_Intermission_0() {
        this.jinit_JObject_0()
        this.initFields_Intermission()
        return this
    }
    setListener_1(l_enableListener) {
        this.f_intermissionEnableListener := l_enableListener
    }
    getTimeDelayHelper_0() {
        return this.f_timeElapsedHelper
    }
    setEnabled_1(l_enabled) {
        this.f_enabled := l_enabled
        if (this.isEnabled_0()) {
            this.getTimeDelayHelper_0().setStartTimeTNT_0()
        }
        this.f_intermissionEnableListener.notifyIntermission_1(l_enabled)
    }
    isEnabled_0() {
        return this.f_enabled
    }
}


