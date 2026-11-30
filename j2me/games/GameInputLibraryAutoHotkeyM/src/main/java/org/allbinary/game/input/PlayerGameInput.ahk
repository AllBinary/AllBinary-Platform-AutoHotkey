; Generated Code Do Not Modify
; package org.allbinary.game.input

class PlayerGameInput extends GameInput {
    static jinterfaces := " GameKeyEventListenerInterface "
    f_gameInputStrings := JNull
    f_playerInputId := 0

    initFields_PlayerGameInput() {
        this.f_gameInputStrings := GameInputStrings.getInstance_0()
    }
    jinit_PlayerGameInput_3(l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId) {
        this.jinit_GameInput_2(l_gameKeyEventList, l_removalGameKeyEventList)
        this.initFields_PlayerGameInput()
        this.f_playerInputId := l_playerInputId
        return this
    }
    onPressGameKeyEvent_1(l_gameKeyEvent) {
        this.add_1(l_gameKeyEvent)
        this.addForRemoval_1(l_gameKeyEvent)
    }
    onDownGameKeyEvent_1(l_gameKeyEvent) {
        this.add_1(l_gameKeyEvent)
    }
    onDownKeyEvent_1(l_gameKeyEvent) {
        this.add_1(l_gameKeyEvent)
        this.addForRemoval_1(l_gameKeyEvent)
    }
    onDownKey_1(l_gameKeyEvent) {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(l_gameKeyEvent.toString_0()).toString_0(), this, this.f_gameInputStrings.f_ON_DOWN_GAME_KEY)
    }
    onUpGameKeyEvent_1(l_gameKeyEvent) {
        this.addForRemoval_1(l_gameKeyEvent)
    }
    onUpKeyEvent_1(l_gameKeyEvent) {
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    getPlayerInputId_0() {
        return this.f_playerInputId
    }
}


