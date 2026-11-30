; Generated Code Do Not Modify
; package org.allbinary.game.view

class TileLayerPositionIntoViewPositionUtil extends JObject {

    initFields_TileLayerPositionIntoViewPositionUtil() {
    }

    jinit_TileLayerPositionIntoViewPositionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TileLayerPositionIntoViewPositionUtil()
        return this
    }
    static init_2(l_gameCanvasInterface, l_viewPosition) {
        l_geographicMapCompositeInterface := l_gameCanvasInterface.getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
        l_tiledLayer := l_geographicMapInterface.getAllBinaryTiledLayer_0()
        l_viewPosition.setTiledLayer_1(l_tiledLayer)
    }
}


