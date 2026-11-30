; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AllBinaryTiledLayerFactory extends JObject {
    static jinterfaces := " AllBinaryTiledLayerFactoryInterface "

    initFields_AllBinaryTiledLayerFactory() {
    }

    jinit_AllBinaryTiledLayerFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryTiledLayerFactory()
        return this
    }
    getInstance_2(l_raceTrackInfo, l_raceTrackData) {
        l_allbinaryTiledLayer := JNull
        l_tiledLayer := TiledLayerFactory().jinit_TiledLayerFactory_0().getInstance_1(l_raceTrackData)
        l_allbinaryTiledLayer := AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer_4(l_raceTrackData.getId_0(), l_tiledLayer, l_raceTrackData.getMapArray_0(), BasicColorFactory.getInstance_0().f_RED.intValue_0())
        l_allbinaryTiledLayer.setCells_1(l_raceTrackData.getMapArray_0())
        return l_allbinaryTiledLayer
    }
    getMiniInstance_1(l_raceTrackData) {
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_tiledLayer := TiledLayerFactory().jinit_TiledLayerFactory_0().getMiniInstance_1(l_raceTrackData)
        l_allbinaryTiledLayer := AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer_4(l_smallIntegerSingletonFactory.getAt_1(JR.i32(JR.i32(l_raceTrackData.getId_0().intValue_0() + 100) + 1)), l_tiledLayer, l_raceTrackData.getMapArray_0(), BasicColorFactory.getInstance_0().f_RED.intValue_0())
        l_allbinaryTiledLayer.setCells_1(l_raceTrackData.getMapArray_0())
        return l_allbinaryTiledLayer
    }
}


