; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class TerrainPatrolAI extends PacePatrolAI {
    f_terrainEventListener := JNull
    f_DOWN := JNull
    f_CLIFF := JNull

    initFields_TerrainPatrolAI() {
        this.f_terrainEventListener := TerrainEventListener().jinit_TerrainEventListener_0()
        this.f_DOWN := AngleFactory.getInstance_0().f_DOWN
        this.f_CLIFF := BasicTerrainInfo().jinit_BasicTerrainInfo_1(this.f_DOWN)
    }
    jinit_TerrainPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_PacePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        this.initFields_TerrainPatrolAI()
        TerrainEventHandler.getInstance_1(l_ownerLayerInterface).addListener_1(this.f_terrainEventListener)
        this.f_terrainEventListener.onTerrainEvent_1(TerrainEventCircularStaticPool.getInstance_0().getNext_1(this.f_CLIFF))
        return this
    }
    update_0() {
        super.update_0()
        this.changeDirectionIfCliffReached_0()
    }
    changeDirectionIfCliffReached_0() {
        l_list := this.f_terrainEventListener.getList_0()
        l_size := l_list.size_0()
        l_index := 0
        jforN71599 := true
        while ((jforN71599 ? (jforN71599 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_terrainEvent := l_list.removeAt_1(l_index)
            l_basicTerrainInfo := l_terrainEvent.getBasicTerrainInfo_0()
            l_angle := l_basicTerrainInfo.getAngle_0()
            if ((JR.eq(l_angle, this.f_DOWN))) {
                this.nextDirection_0()
                if ((!this.f_isFollowLimitedByTerrain)) {
                    this.f_logUtil.putF_3("Following Limited", this, "onTerrainEvent")
                    this.f_isFollowLimitedByTerrain := true
                }
            }
        }
    }
}


