; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEvent extends CompleteMotionGestureInputEvent {
    static jinterfaces := " GameKeyEventSourceInterface "
    f_gameKey := JNull
    f_gameKeyEvent := JNull

    initFields_GameKeyCompleteMotionGestureInputEvent() {
        this.f_gameKey := GameKey.f_NULL_GAME_KEY
        this.f_gameKeyEvent := GameKeyEvent.f_NONE
    }
    jinit_GameKeyCompleteMotionGestureInputEvent_3(l_name, l_motionGestureInput, l_inputToGameKeyMapping) {
        this.jinit_CompleteMotionGestureInputEvent_2(l_name, l_motionGestureInput)
        this.initFields_GameKeyCompleteMotionGestureInputEvent()
        return this
    }
    getSourceId_0() {
        return 0
    }
    update_0() {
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


