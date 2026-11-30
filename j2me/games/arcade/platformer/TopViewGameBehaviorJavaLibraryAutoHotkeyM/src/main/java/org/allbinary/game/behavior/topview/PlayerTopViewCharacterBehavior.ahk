; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class PlayerTopViewCharacterBehavior extends TopViewCharacterBehavior {
    f_logUtil := JNull

    initFields_PlayerTopViewCharacterBehavior() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_PlayerTopViewCharacterBehavior_0() {
        this.jinit_TopViewCharacterBehavior_0()
        this.initFields_PlayerTopViewCharacterBehavior()
        return this
    }
    terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition) {
        TrackingEventHandler.getInstance_0().fireEvent_1(TrackingEventCircularStaticPool.getInstance_0().getNextInstance_1(l_layer))
    }
    terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) {
        l_basicGeographicMapUtil := BasicGeographicMapUtil.getInstance_0()
        l_basicGeographicMapUtil.setPosition_3(l_geographicMapInterfaceArray, l_x, l_y)
    }
    moveIfOnScreen_3(l_layer, l_ax, l_ay) {
    }
    isTiledLayerMoveable_3(l_terrainTiledLayer, l_x, l_y) {
        return ((((JR.i32(l_terrainTiledLayer.getXP_0() + DisplayInfoSingleton.getInstance_0().getLastWidth_0()) < l_terrainTiledLayer.getWidth_0()) || (l_x < 0))) && (((l_terrainTiledLayer.getXP_0() > 0) || (l_x > 0))))
    }
}


