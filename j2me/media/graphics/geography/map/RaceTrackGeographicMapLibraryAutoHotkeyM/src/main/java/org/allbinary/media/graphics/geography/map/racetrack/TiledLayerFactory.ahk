; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class TiledLayerFactory extends JObject {

    initFields_TiledLayerFactory() {
    }

    jinit_TiledLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TiledLayerFactory()
        return this
    }
    getInstance_1(l_raceTrackData) {
        l_mapArray := l_raceTrackData.getMapArray_0()
        return TiledLayer().jinit_TiledLayer_5(l_mapArray[1].Length, l_mapArray.Length, l_raceTrackData.getTileSetImage_0(), l_raceTrackData.getCellWidth_0(), l_raceTrackData.getCellHeight_0())
    }
    getMiniInstance_1(l_raceTrackData) {
        l_mapArray := l_raceTrackData.getMapArray_0()
        return TiledLayer().jinit_TiledLayer_5(l_mapArray[1].Length, l_mapArray.Length, l_raceTrackData.getMiniTileSetImage_0(), l_raceTrackData.getMiniCellWidth_0(), l_raceTrackData.getMiniCellHeight_0())
    }
}


