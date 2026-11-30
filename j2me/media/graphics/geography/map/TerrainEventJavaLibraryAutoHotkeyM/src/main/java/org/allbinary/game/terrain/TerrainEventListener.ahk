; Generated Code Do Not Modify
; package org.allbinary.game.terrain

class TerrainEventListener extends JObject {
    static jinterfaces := " TerrainEventListenerInterface "
    f_list := JNull

    initFields_TerrainEventListener() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_TerrainEventListener_0() {
        this.jinit_JObject_0()
        this.initFields_TerrainEventListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(EventStrings.getInstance_0().f_PERFORMANCE_MESSAGE, this)
    }
    onTerrainEvent_1(l_terrainEvent) {
        this.f_list.clear_0()
        this.f_list.add_1(l_terrainEvent)
    }
    getList_0() {
        return this.f_list
    }
}


