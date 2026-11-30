; Generated Code Do Not Modify
; package org.allbinary.view.event

class ViewPositionEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ViewPositionEventHandler")
            return
        ViewPositionEventHandler.f_SINGLETON := ViewPositionEventHandler().jinit_ViewPositionEventHandler_0()
    }

    initFields_ViewPositionEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return ViewPositionEventHandler.f_SINGLETON
    }
    jinit_ViewPositionEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_ViewPositionEventHandler()
        return this
    }
    addListener_1(l_layerInterface) {
        if ((!this.f_list.contains_1(l_layerInterface))) {
            this.f_list.add_1(l_layerInterface)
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
                l_layerInterface := this.f_list.f_objectArray[l_index + 1]
                l_layerInterface.onChangeEvent_1(l_eventObject)
            } catch Any as jcaughtN69703e {
                jcaughtN69703 := JR.caught(jcaughtN69703e)
                if (JR.instanceOf(jcaughtN69703, "Exception")) {
                    l_e := jcaughtN69703
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69703
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_viewPositionEventListenerInterface := (l_eventListenerInterface)
        l_viewPositionEventListenerInterface.onChangeEvent_1(l_eventObject)
    }
}


