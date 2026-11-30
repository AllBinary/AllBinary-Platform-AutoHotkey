; Generated Code Do Not Modify
; package org.allbinary.game.input.event

class PressGameKeyEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PressGameKeyEventHandler")
            return
        PressGameKeyEventHandler.f_instance := PressGameKeyEventHandler().jinit_PressGameKeyEventHandler_0()
    }

    initFields_PressGameKeyEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return PressGameKeyEventHandler.f_instance
    }
    jinit_PressGameKeyEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_PressGameKeyEventHandler()
        return this
    }
    addListener_1(l_playerGameInput) {
        if ((!this.f_list.contains_1(l_playerGameInput))) {
            this.f_list.add_1(l_playerGameInput)
        }
    }
    removeAllListeners_0() {
        this.f_list.clear_0()
        super.removeAllListeners_0()
    }
    removeListener_1(l_eventListenerInterface) {
        this.f_list.remove_1(l_eventListenerInterface)
        super.removeListener_1(l_eventListenerInterface)
    }
    fireEvent_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_playerGameInput := this.f_list.f_objectArray[l_index + 1]
                l_playerGameInput.onPressGameKeyEvent_1(l_eventObject)
            } catch Any as jcaughtN68962e {
                jcaughtN68962 := JR.caught(jcaughtN68962e)
                if (JR.instanceOf(jcaughtN68962, "Exception")) {
                    l_e := jcaughtN68962
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68962
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_pressGameKeyEventListenerInterface := (l_eventListenerInterface)
        l_pressGameKeyEventListenerInterface.onPressGameKeyEvent_1(l_eventObject)
    }
}


