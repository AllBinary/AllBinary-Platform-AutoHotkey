; Generated Code Do Not Modify
; package org.allbinary.media.audio

class BasicPlayer extends JObject {
    static jinterfaces := " Player TimeBaseInterface Controllable2 "
    f_listenersList := JNull
    f_timeBase := JNull
    f_stateP := 0
    f_loopCountP := 0
    static f_CONTROL_TYPE := "ToneControl"

    initFields_BasicPlayer() {
        this.f_listenersList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_BasicPlayer_0() {
        this.jinit_JObject_0()
        this.initFields_BasicPlayer()
        this.setLoopCount_1(0)
        this.setState_1(Player.f_UNREALIZED)
        return this
    }
    getContentType_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getControl_1(l_controlType) {
        return NullControl().jinit_NullControl_0()
    }
    getControls_0() {
        return JR.newArray(0, JNull)
    }
    close_0() {
    }
    addPlayerListener_1(l_playerListener) {
        if ((!this.f_listenersList.contains_1(l_playerListener))) {
            this.f_listenersList.add_1(l_playerListener)
        }
    }
    removePlayerListener_1(l_playerListener) {
        this.f_listenersList.remove_1(l_playerListener)
    }
    getState_0() {
        return this.f_stateP
    }
    setState_1(l_state) {
        this.f_stateP := l_state
    }
    getDuration_0() {
        return 0
    }
    getMediaTime_0() {
        return 0
    }
    getTimeBase_0() {
        return this.f_timeBase
    }
    setTimeBase_1(l_timeBase) {
        this.f_timeBase := l_timeBase
    }
    deallocate_0() {
    }
    prefetch_0() {
    }
    realize_0() {
    }
    setLoopCount_1(l_count) {
        this.f_loopCountP := l_count
    }
    getLoopCount_0() {
        return this.f_loopCountP
    }
    setMediaTime_1(l_now) {
        return 0
    }
    start_0() {
        this.setState_1(Player.f_STARTED)
    }
    stop_0() {
        this.setState_1(Player.f_PREFETCHED)
    }
    setVolume_2(l_leftVolume, l_rightVolume) {
    }
}


