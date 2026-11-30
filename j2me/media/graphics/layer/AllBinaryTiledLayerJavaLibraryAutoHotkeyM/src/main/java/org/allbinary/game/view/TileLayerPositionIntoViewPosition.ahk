; Generated Code Do Not Modify
; package org.allbinary.game.view

class TileLayerPositionIntoViewPosition extends ViewPosition {
    f_tiledLayer := JNull

    initFields_TileLayerPositionIntoViewPosition() {
        this.f_tiledLayer := NullLayer.getInstance_0()
    }
    jinit_TileLayerPositionIntoViewPosition_0() {
        this.jinit_ViewPosition_3(0, 0, 0)
        this.initFields_TileLayerPositionIntoViewPosition()
        return this
    }
    getX_0() {
        return (super.getX_0() - this.f_tiledLayer.getXP_0())
    }
    getY_0() {
        return (super.getY_0() - this.f_tiledLayer.getYP_0())
    }
    getZ_0() {
        return (super.getZ_0() - this.f_tiledLayer.getZP_0())
    }
    setTiledLayer_1(l_tiledLayer) {
        this.f_tiledLayer := l_tiledLayer
    }
}


