; Generated Code Do Not Modify
; package org.allbinary.game.input

class CompleteMotionGestureInputEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "CompleteMotionGestureInputEventHandler")
            return
        CompleteMotionGestureInputEventHandler.f_SINGLETON := CompleteMotionGestureInputEventHandler().jinit_CompleteMotionGestureInputEventHandler_0()
    }

    initFields_CompleteMotionGestureInputEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return CompleteMotionGestureInputEventHandler.f_SINGLETON
    }
    jinit_CompleteMotionGestureInputEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_CompleteMotionGestureInputEventHandler()
        return this
    }
    addListener_1(l_completeMotionGestureInputEventListener) {
        if ((!this.f_list.contains_1(l_completeMotionGestureInputEventListener))) {
            this.f_list.add_1(l_completeMotionGestureInputEventListener)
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
                l_completeMotionGestureInputEventListener := this.f_list.f_objectArray[l_index + 1]
                l_completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent_1(l_eventObject)
            } catch Any as jcaughtN67818e {
                jcaughtN67818 := JR.caught(jcaughtN67818e)
                if (JR.instanceOf(jcaughtN67818, "Exception")) {
                    l_e := jcaughtN67818
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN67818
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_completeMotionGestureInputEventListenerInterface := l_eventListenerInterface
        l_completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent_1(l_eventObject)
    }
}


