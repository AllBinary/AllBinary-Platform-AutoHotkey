; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class GameKeyEventFactory extends JObject {
    f_logUtil := JNull
    f_TOUCH_BUTTON_SOURCE_ID := 0
    f_MOTION_GESTURE_SOURCE_ID := 0
    f_MAX_SOURCES := 0
    f_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyEventFactory")
            return
        GameKeyEventFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameKeyEventFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_TOUCH_BUTTON_SOURCE_ID := 2
        this.f_MOTION_GESTURE_SOURCE_ID := 3
        this.f_MAX_SOURCES := 4
        this.f_ARRAY := JR.newArray2(this.f_MAX_SOURCES, InputFactory.getInstance_0().f_MAX, JNull)
    }
    static getInstance_0() {
        if ((JR.eq(GameKeyEventFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameKeyEventFactory.f_instance := GameKeyEventFactory().jinit_GameKeyEventFactory_0()
        }
        return GameKeyEventFactory.f_instance
    }
    jinit_GameKeyEventFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyEventFactory()
        return this
    }
    init_0() {
        l_nullUtil := NullUtil.getInstance_0()
        l_size := InputFactory.getInstance_0().f_MAX
        l_index := this.f_MAX_SOURCES
        while ((((--l_index) >= 0))) {
            l_index2 := l_size
            while ((((--l_index2) >= 0))) {
                this.f_ARRAY[l_index + 1][l_index2 + 1] := GameKeyEvent.createEvent_3(l_nullUtil.f_NULL_OBJECT, l_index, l_index2)
            }
        }
    }
    getInstanceForKey_2(l_anyType, l_key) {
        l_gameKeyEvent := this.f_ARRAY[l_anyType.getSourceId_0() + 1][l_key + 1]
        return l_gameKeyEvent
    }
    getInstanceForInput_2(l_anyType, l_input) {
        l_gameKeyEvent := this.f_ARRAY[l_anyType.getSourceId_0() + 1][l_input.getId_0() + 1]
        return l_gameKeyEvent
    }
}


