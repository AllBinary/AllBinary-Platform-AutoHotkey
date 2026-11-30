; Generated Code Do Not Modify
; package org.allbinary.game.layer.pickup

class RaceTrackPickupLayer extends PickupLayer {
    f_viewPositionEventHandler := JNull
    static f_NAME := "RaceTrackPickupLayer"

    initFields_RaceTrackPickupLayer() {
        this.f_viewPositionEventHandler := ViewPositionEventHandler.getInstance_0()
    }
    jinit_RaceTrackPickupLayer_0() {
        this.jinit_PickupLayer_7(RaceTrackPickupLayer.f_NAME, RemoteInfo.f_REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.f_NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0())
        this.initFields_RaceTrackPickupLayer()
        return this
    }
    setTiledLayer_1(l_tiledLayer) {
        l_viewPosition := this.getViewPosition_0()
        l_viewPosition.setTiledLayer_1(l_tiledLayer)
        this.f_viewPositionEventHandler.addListener_1(this)
    }
    setDestroyed_1(l_destroyed) {
        super.setDestroyed_1(l_destroyed)
        if (this.isDestroyed_0()) {
            this.f_viewPositionEventHandler.removeListener_1(this)
        }
    }
}


