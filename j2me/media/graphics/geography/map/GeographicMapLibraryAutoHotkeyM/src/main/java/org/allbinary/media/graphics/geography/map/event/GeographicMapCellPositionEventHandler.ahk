; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapCellPositionEventHandler")
            return
        GeographicMapCellPositionEventHandler.f_instance := GeographicMapCellPositionEventHandler().jinit_GeographicMapCellPositionEventHandler_0()
    }

    initFields_GeographicMapCellPositionEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_0() {
        return GeographicMapCellPositionEventHandler.f_instance
    }
    jinit_GeographicMapCellPositionEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_GeographicMapCellPositionEventHandler()
        return this
    }
    addListener_1(l_miniMapLayer) {
        if ((!this.f_list.contains_1(l_miniMapLayer))) {
            this.f_list.add_1(l_miniMapLayer)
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
                l_miniMapLayer := this.f_list.get_1(l_index)
                l_miniMapLayer.onGeographicMapCellPositionEvent_1(l_eventObject)
            } catch Any as jcaughtN70529e {
                jcaughtN70529 := JR.caught(jcaughtN70529e)
                if (JR.instanceOf(jcaughtN70529, "Exception")) {
                    l_e := jcaughtN70529
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN70529
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    fireRemoveEvent_1(l_eventObject) {
        l_list := this.f_eventListenerInterfaceList
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_miniMapLayer := this.f_list.get_1(l_index)
                l_miniMapLayer.onRemoveGeographicMapCellPositionEvent_1(l_eventObject)
            } catch Any as jcaughtN70969e {
                jcaughtN70969 := JR.caught(jcaughtN70969e)
                if (JR.instanceOf(jcaughtN70969, "Exception")) {
                    l_e := jcaughtN70969
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN70969
                }
            }
        }
        l_eventListenerInterface := JNull
        l_geographicMapCellPositionEventListenerInterface := JNull
        l_size := l_list.size_0()
        l_index := 0
        jforN71369 := true
        while ((jforN71369 ? (jforN71369 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            try {
                l_eventListenerInterface := l_list.get_1(l_index)
                l_geographicMapCellPositionEventListenerInterface := (l_eventListenerInterface)
                l_geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent_1(l_eventObject)
            } catch Any as jcaughtN71377e {
                jcaughtN71377 := JR.caught(jcaughtN71377e)
                if (JR.instanceOf(jcaughtN71377, "Exception")) {
                    l_e := jcaughtN71377
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN71377
                }
            }
        }
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_geographicMapCellPositionEventListenerInterface := (l_eventListenerInterface)
        l_geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent_1(l_eventObject)
    }
}


