; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class GameRunnable extends JObject {
    static jinterfaces := " Runnable "
    f_WAIT := 0
    f_FAST := 0
    f_waitInMillis := 0

    initFields_GameRunnable() {
        this.f_WAIT := 240
        this.f_FAST := 60
        this.f_waitInMillis := this.f_WAIT
    }
    jinit_GameRunnable_0() {
        this.jinit_JObject_0()
        this.initFields_GameRunnable()
        return this
    }
    run_0() {
        DisplayInfoSingleton.getInstance_0().process_0()
    }
    processLoopSleep_0() {
        JThread.sleep_1(this.f_waitInMillis)
    }
}


