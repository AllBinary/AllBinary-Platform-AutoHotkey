; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class BasicGeographicMapFactory extends JObject {

    initFields_BasicGeographicMapFactory() {
    }

    jinit_BasicGeographicMapFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicGeographicMapFactory()
        return this
    }
    getInstance_5(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory) {
        return BasicGeographicMap().jinit_BasicGeographicMap_9(SmallIntegerSingletonFactory.getInstance_0().getAt_1(JR.i32(JR.i32(l_raceTrackInfo.getId_0().intValue_0() + 100) + 1)), l_raceTrackInfo.getName_0(), l_raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), l_tiledLayerFactoryInterface.getMiniInstance_1(l_raceTrackData), BasicColorFactory.getInstance_0().f_CLEAR_COLOR, BasicColorFactory.getInstance_0().f_CLEAR_COLOR, l_geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory().jinit_GeographicMapCellPositionBaseFactory_0(), l_geographicMapCellTypeFactory)
    }
}


