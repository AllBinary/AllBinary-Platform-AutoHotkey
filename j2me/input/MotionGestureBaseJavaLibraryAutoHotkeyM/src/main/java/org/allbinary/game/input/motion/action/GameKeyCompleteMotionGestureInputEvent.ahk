; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEvent extends CompleteMotionGestureInputEvent {
    static jinterfaces := " GameKeyEventSourceInterface "
    f_gameKeyEventFactory := JNull
    f_SOURCE_ID := 0
    f_gameKey := JNull
    f_gameKeyEvent := JNull
    f_inputToGameKeyMapping := JNull

    initFields_GameKeyCompleteMotionGestureInputEvent() {
        this.f_gameKeyEventFactory := GameKeyEventFactory.getInstance_0()
        this.f_SOURCE_ID := this.f_gameKeyEventFactory.f_MOTION_GESTURE_SOURCE_ID
        this.f_gameKey := GameKey.f_NULL_GAME_KEY
        this.f_gameKeyEvent := GameKeyEvent.f_NONE
    }
    jinit_GameKeyCompleteMotionGestureInputEvent_3(l_name, l_motionGestureInput, l_inputToGameKeyMapping) {
        this.jinit_CompleteMotionGestureInputEvent_2(l_name, l_motionGestureInput)
        this.initFields_GameKeyCompleteMotionGestureInputEvent()
        this.f_inputToGameKeyMapping := l_inputToGameKeyMapping
        GameKeyCompleteMotionGestureInputEventFactory.getInstance_0().add_1(this)
        this.update_0()
        return this
    }
    getSourceId_0() {
        return this.f_SOURCE_ID
    }
    update_0() {
        try {
            this.setGameKey_1(this.f_inputToGameKeyMapping.getInstance_1(this.getMotionGestureInput_0().getId_0()))
            this.setGameKeyEvent_1(this.f_gameKeyEventFactory.getInstanceForInput_2(this, this.getGameKey_0()))
        } catch Any as jcaughtN68483e {
            jcaughtN68483 := JR.caught(jcaughtN68483e)
            if (JR.instanceOf(jcaughtN68483, "Exception")) {
                l_e := jcaughtN68483
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_UPDATE, l_e)
            } else {
                throw jcaughtN68483
            }
        }
    }
    setGameKeyEvent_1(l_gameKeyEvent) {
        this.f_gameKeyEvent := l_gameKeyEvent
    }
    getGameKeyEvent_0() {
        return this.f_gameKeyEvent
    }
    setGameKey_1(l_gameKey) {
        this.f_gameKey := l_gameKey
    }
    getGameKey_0() {
        return this.f_gameKey
    }
}


