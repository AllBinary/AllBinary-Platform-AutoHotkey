; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping

class MotionInputMappingEventListener extends JObject {
    static jinterfaces := " InputMappingEventListenerInterface "

    initFields_MotionInputMappingEventListener() {
    }

    jinit_MotionInputMappingEventListener_0() {
        this.jinit_JObject_0()
        this.initFields_MotionInputMappingEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onInputMappingEvent_1(l_inputMappingEvent) {
        GameKeyCompleteMotionGestureInputEventFactory.getInstance_0().updateAll_0()
        BasicTouchInputFactory.getInstance_0().updateAll_1(l_inputMappingEvent.getInputToGameKeyMapping_0())
    }
}


