; Generated Code Do Not Modify
; package org.allbinary.game.view

class StaticTileLayerIntoPositionViewPosition extends ViewPosition {
    static f_tiledLayer := JNull
    static f_layer := JNull

    static __New() {
        if (this.Prototype.__Class != "StaticTileLayerIntoPositionViewPosition")
            return
        StaticTileLayerIntoPositionViewPosition.f_tiledLayer := NullLayer.getInstance_0()
        StaticTileLayerIntoPositionViewPosition.f_layer := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }

    initFields_StaticTileLayerIntoPositionViewPosition() {
    }
    jinit_StaticTileLayerIntoPositionViewPosition_0() {
        this.jinit_ViewPosition_3(0, 0, 0)
        this.initFields_StaticTileLayerIntoPositionViewPosition()
        return this
    }
    getX_0() {
        return (super.getX_0() - StaticTileLayerIntoPositionViewPosition.f_tiledLayer.getXP_0())
    }
    getY_0() {
        return (super.getY_0() - StaticTileLayerIntoPositionViewPosition.f_tiledLayer.getYP_0())
    }
    getZ_0() {
        return (super.getZ_0() - StaticTileLayerIntoPositionViewPosition.f_tiledLayer.getZP_0())
    }
    static setTiledLayer_1(l_tiledLayer) {
        StaticTileLayerIntoPositionViewPosition.f_tiledLayer := l_tiledLayer
    }
}


