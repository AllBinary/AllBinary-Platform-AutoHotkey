; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapEventHandler")
            return
        GeographicMapEventHandler.f_instance := GeographicMapEventHandler().jinit_GeographicMapEventHandler_0()
    }

    initFields_GeographicMapEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return GeographicMapEventHandler.f_instance
    }
    jinit_GeographicMapEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GeographicMapEventHandler()
        return this
    }
    addListener_1(l_gameLayer) {
        if ((!this.f_list.contains_1(l_gameLayer))) {
            this.f_list.add_1(l_gameLayer)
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
    fireEvent_0() {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_gameLayer := this.f_list.get_1(l_index)
                l_gameLayer.move_0()
            } catch Any as jcaughtN69978e {
                jcaughtN69978 := JR.caught(jcaughtN69978e)
                if (JR.instanceOf(jcaughtN69978, "Exception")) {
                    l_e := jcaughtN69978
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69978
                }
            }
        }
    }
}


