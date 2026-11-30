; Generated Code Do Not Modify
; package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEventFactory extends JObject {
    f_logUtil := JNull
    f_eventList := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyCompleteMotionGestureInputEventFactory")
            return
        GameKeyCompleteMotionGestureInputEventFactory.f_SINGLETON := GameKeyCompleteMotionGestureInputEventFactory().jinit_GameKeyCompleteMotionGestureInputEventFactory_0()
    }

    initFields_GameKeyCompleteMotionGestureInputEventFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_eventList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_GameKeyCompleteMotionGestureInputEventFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyCompleteMotionGestureInputEventFactory()
        return this
    }
    static getInstance_0() {
        return GameKeyCompleteMotionGestureInputEventFactory.f_SINGLETON
    }
    add_1(l_gameKeyCompleteMotionGestureInputEvent) {
        this.f_eventList.add_1(l_gameKeyCompleteMotionGestureInputEvent)
    }
    updateAll_0() {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).appendint_1(this.f_eventList.size_0()).toString_0(), this, "updateAll")
        l_index := JR.i32(this.f_eventList.size_0() - 1)
        jforN68538 := true
        while ((jforN68538 ? (jforN68538 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_gameKeyCompleteMotionGestureInputEvent := this.f_eventList.f_objectArray[l_index + 1]
            l_gameKeyCompleteMotionGestureInputEvent.update_0()
        }
    }
}


