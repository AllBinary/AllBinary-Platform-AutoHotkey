; Generated Code Do Not Modify
; package org.allbinary.layer.event

class LayerManagerEventHandler extends BasicEventHandler {
    f_list := JNull
    f_CREATE := JNull
    f_DELETE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerManagerEventHandler")
            return
        LayerManagerEventHandler.f_instance := LayerManagerEventHandler().jinit_LayerManagerEventHandler_0()
    }

    initFields_LayerManagerEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_CREATE := "Create"
        this.f_DELETE := "Delete"
    }
    static getInstance_0() {
        return LayerManagerEventHandler.f_instance
    }
    jinit_LayerManagerEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_LayerManagerEventHandler()
        return this
    }
    addListener_1(l_layerManagerEventListener) {
        if ((!this.f_list.contains_1(l_layerManagerEventListener))) {
            this.f_list.add_1(l_layerManagerEventListener)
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
                l_layerManagerEventListener := this.f_list.f_objectArray[l_index + 1]
                l_layerManagerEventListener.onCreateLayerManagerEvent_1(l_eventObject)
            } catch Any as jcaughtN68395e {
                jcaughtN68395 := JR.caught(jcaughtN68395e)
                if (JR.instanceOf(jcaughtN68395, "Exception")) {
                    l_e := jcaughtN68395
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68395
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    fireDeleteEvent_1(l_eventObject) {
        l_index := this.f_list.size_0()
        while ((((--l_index) >= 0))) {
            try {
                l_layerManagerEventListener := this.f_list.f_objectArray[l_index + 1]
                l_layerManagerEventListener.onDeleteLayerManagerEvent_1(l_eventObject)
            } catch Any as jcaughtN68888e {
                jcaughtN68888 := JR.caught(jcaughtN68888e)
                if (JR.instanceOf(jcaughtN68888, "Exception")) {
                    l_e := jcaughtN68888
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN68888
                }
            }
        }
        l_eventListenerInterfaceList := this.f_eventListenerInterfaceList
        l_eventListenerInterface := JNull
        l_layerManagerEventListenerInterface := JNull
        l_listenerIndex := 0
        while ((l_listenerIndex < l_eventListenerInterfaceList.size_0())) {
            try {
                l_eventListenerInterface := l_eventListenerInterfaceList.f_objectArray[l_listenerIndex + 1]
                l_layerManagerEventListenerInterface := (l_eventListenerInterface)
                l_layerManagerEventListenerInterface.onDeleteLayerManagerEvent_1(l_eventObject)
            } catch Any as jcaughtN69330e {
                jcaughtN69330 := JR.caught(jcaughtN69330e)
                if (JR.instanceOf(jcaughtN69330, "Exception")) {
                    l_e := jcaughtN69330
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69330
                }
            }
            l_listenerIndex++
        }
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_layerManagerEventListenerInterface := (l_eventListenerInterface)
        l_layerManagerEventListenerInterface.onCreateLayerManagerEvent_1(l_eventObject)
    }
}


