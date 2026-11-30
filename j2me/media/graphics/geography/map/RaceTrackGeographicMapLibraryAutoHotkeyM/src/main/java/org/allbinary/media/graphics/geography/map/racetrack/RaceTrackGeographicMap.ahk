; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMap extends BaseRaceTrackGeographicMap {
    f_customMapGenerator := JNull

    initFields_RaceTrackGeographicMap() {
    }
    jinit_RaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory) {
        this.jinit_BaseRaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface.getInstance_2(l_raceTrackInfo, l_raceTrackData), BasicGeographicMapFactory().jinit_BasicGeographicMapFactory_0().getInstance_5(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory)
        this.initFields_RaceTrackGeographicMap()
        this.f_customMapGenerator := l_customMapGeneratorBaseFactory.create_1(this)
        return this
    }
    getCustomMapGenerator_0() {
        return this.f_customMapGenerator
    }
    isValid_1(l_geographicMapCellPosition) {
        l_customMapArray := this.f_customMapGenerator.getCustomMapArray_0()
        if ((l_geographicMapCellPosition.getColumn_0() >= l_customMapArray[1].Length)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Column: ")
            l_stringBuffer.appendint_1(l_geographicMapCellPosition.getColumn_0())
            l_stringBuffer.append_1(" not in: ")
            l_stringBuffer.appendint_1(l_customMapArray[1].Length)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            if ((l_geographicMapCellPosition.getColumn_0() == l_customMapArray[1].Length)) {
                return true
            } else {
                return false
            }
        } else if ((l_geographicMapCellPosition.getRow_0() > l_customMapArray.Length)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Row: ")
            l_stringBuffer.appendint_1(l_geographicMapCellPosition.getRow_0())
            l_stringBuffer.append_1(" not in: ")
            l_stringBuffer.appendint_1(l_customMapArray.Length)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            if ((l_geographicMapCellPosition.getRow_0() == l_customMapArray.Length)) {
                return true
            } else {
                return false
            }
        }
        return true
    }
}


