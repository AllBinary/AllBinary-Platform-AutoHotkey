; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class BaseRaceTrackGeographicMap extends BasicGeographicMap {
    static jinterfaces := " RaceTrackGeographicMapInterface "
    f_logUtil := JNull
    f_raceTrackInfo := JNull
    f_raceTrackData := JNull
    f_miniGeographicMap := JNull

    initFields_BaseRaceTrackGeographicMap() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BaseRaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory) {
        this.jinit_BasicGeographicMap_9(l_raceTrackInfo.getId_0(), l_raceTrackInfo.getName_0(), l_raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), l_tiledLayer, l_raceTrackInfo.getForegroundBasicColor_0(), l_raceTrackInfo.getBackgroundBasicColor_0(), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory)
        this.initFields_BaseRaceTrackGeographicMap()
        this.f_raceTrackInfo := l_raceTrackInfo
        this.f_raceTrackData := l_raceTrackData
        this.f_miniGeographicMap := l_miniGeographicMap
        l_miniTiledLayer := this.f_miniGeographicMap.getAllBinaryTiledLayer_0()
        if ((l_miniTiledLayer.getColumns_0() != this.getGeographicMapCellPositionFactory_0().getColumns_0())) {
            l_error := StringMaker().jinit_StringMaker_0().append_1("RaceTrackMap has incorrect Mini Map columns: ").appendint_1(l_miniTiledLayer.getColumns_0()).append_1(" != ").appendint_1(this.getGeographicMapCellPositionFactory_0().getColumns_0()).toString_0()
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR)
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
        }
        if ((l_miniTiledLayer.getRows_0() != this.getGeographicMapCellPositionFactory_0().getRows_0())) {
            l_error := "RaceTrackMap has incorrect Mini Map rows"
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR)
            throw JR.throwable(Exception().jinit_Exception_1(l_error))
        }
        return this
    }
    getRaceTrackInfo_0() {
        return this.f_raceTrackInfo
    }
    setRaceTrackInfo_1(l_aRaceTrackInfo) {
        this.f_raceTrackInfo := l_aRaceTrackInfo
    }
    setMiniBasicGeographicMap_1(l_miniBasicGeographicMap) {
        this.f_miniGeographicMap := l_miniBasicGeographicMap
    }
    getMiniBasicGeographicMap_0() {
        return this.f_miniGeographicMap
    }
    getRaceTrackData_0() {
        return this.f_raceTrackData
    }
    setRaceTrackData_1(l_raceTrackData) {
        this.f_raceTrackData := l_raceTrackData
    }
    getId_0() {
        return super.getId_0()
    }
    getName_0() {
        return super.getName_0()
    }
    reset_0() {
        super.reset_0()
    }
    getAllBinaryTiledLayer_0() {
        return super.getAllBinaryTiledLayer_0()
    }
    getCellTypeFromMapCellTypeInt_1(l_cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
    }
    getCellTypeAt_1(l_cellPosition) {
        return super.getCellTypeAt_1(l_cellPosition)
    }
    getForegroundBasicColor_0() {
        return super.getForegroundBasicColor_0()
    }
    getBackgroundBasicColor_0() {
        return super.getBackgroundBasicColor_0()
    }
}


