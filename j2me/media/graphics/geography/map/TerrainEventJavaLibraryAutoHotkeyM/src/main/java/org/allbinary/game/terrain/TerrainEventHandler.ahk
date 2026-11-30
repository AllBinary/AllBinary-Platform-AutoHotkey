; Generated Code Do Not Modify
; package org.allbinary.game.terrain

class TerrainEventHandler extends BasicEventHandler {
    f_list := JNull
    static f_hashtable := JNull

    static __New() {
        if (this.Prototype.__Class != "TerrainEventHandler")
            return
        TerrainEventHandler.f_hashtable := StdUtil.getInstance_0().f_NULL_TABLE
    }

    initFields_TerrainEventHandler() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static init_0() {
        TerrainEventHandler.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }
    static getInstance_1(l_anyType) {
        l_eventHandlerCanBeNull := TerrainEventHandler.f_hashtable.get_1(l_anyType)
        if ((l_eventHandlerCanBeNull == JNull)) {
            l_eventHandlerCanBeNull := TerrainEventHandler().jinit_TerrainEventHandler_0()
            TerrainEventHandler.f_hashtable.put_2(l_anyType, l_eventHandlerCanBeNull)
        }
        return l_eventHandlerCanBeNull
    }
    jinit_TerrainEventHandler_0() {
        this.jinit_BasicEventHandler_0()
        this.initFields_TerrainEventHandler()
        return this
    }
    addListener_1(l_terrainEventListener) {
        if ((!this.f_list.contains_1(l_terrainEventListener))) {
            this.f_list.add_1(l_terrainEventListener)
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
                l_terrainEventListener := this.f_list.get_1(l_index)
                l_terrainEventListener.onTerrainEvent_1(l_eventObject)
            } catch Any as jcaughtN69438e {
                jcaughtN69438 := JR.caught(jcaughtN69438e)
                if (JR.instanceOf(jcaughtN69438, "Exception")) {
                    l_e := jcaughtN69438
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, EventStrings.getInstance_0().f_FIRE_EVENT, l_e)
                } else {
                    throw jcaughtN69438
                }
            }
        }
        super.fireEvent_1(l_eventObject)
    }
    process_2(l_eventObject, l_eventListenerInterface) {
        l_terrainEventListenerInterface := l_eventListenerInterface
        l_terrainEventListenerInterface.onTerrainEvent_1(l_eventObject)
    }
}


