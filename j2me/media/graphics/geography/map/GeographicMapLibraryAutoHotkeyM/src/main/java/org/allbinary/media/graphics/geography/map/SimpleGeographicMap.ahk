; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class SimpleGeographicMap extends JObject {
    f_commonStrings := JNull
    f_id := JNull
    f_name := JNull
    f_cellTypeIdToGeographicMapCellType := JNull
    f_tiledLayer := JNull
    f_foregroundBasicColor := JNull
    f_backgroundBasicColor := JNull
    f_geographicMapCellTypeFactory := JNull

    initFields_SimpleGeographicMap() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_foregroundBasicColor := BasicColorFactory.getInstance_0().f_NULL_COLOR
        this.f_backgroundBasicColor := BasicColorFactory.getInstance_0().f_NULL_COLOR
        this.f_geographicMapCellTypeFactory := GeographicMapCellTypeFactory.getInstance_0()
    }
    jinit_SimpleGeographicMap_6(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor) {
        this.jinit_JObject_0()
        this.initFields_SimpleGeographicMap()
        this.f_id := l_id
        this.f_name := l_name
        this.f_cellTypeIdToGeographicMapCellType := l_cellTypeIdToGeographicMapCellType
        this.f_tiledLayer := l_tiledLayer
        this.setBackgroundBasicColor_1(l_backgroundBasicColor)
        this.setForegroundBasicColor_1(l_foregroundBasicColor)
        return this
    }
    getId_0() {
        return this.f_id
    }
    getName_0() {
        return this.f_name
    }
    reset_0() {
    }
    getAllBinaryTiledLayer_0() {
        return this.f_tiledLayer
    }
    getCellTypeAt_1(l_cellPosition) {
        l_i_column := l_cellPosition.getColumn_0()
        l_i_row := l_cellPosition.getRow_0()
        l_cellTypeId := this.f_tiledLayer.getCell_2(l_i_column, l_i_row)
        if ((l_cellTypeId < 0)) {
            l_cellTypeId := this.f_tiledLayer.getAnimatedTile_1(l_cellTypeId)
        }
        return this.f_geographicMapCellTypeFactory.get_1(this.f_cellTypeIdToGeographicMapCellType[l_cellTypeId + 1])
    }
    getCellTypeFromMapCellTypeInt_1(l_cellTypeId) {
        return this.f_cellTypeIdToGeographicMapCellType[l_cellTypeId + 1]
    }
    getForegroundBasicColor_0() {
        return this.f_foregroundBasicColor
    }
    setForegroundBasicColor_1(l_foregroundBasicColor) {
        this.f_foregroundBasicColor := l_foregroundBasicColor
    }
    getBackgroundBasicColor_0() {
        return this.f_backgroundBasicColor
    }
    setBackgroundBasicColor_1(l_backgroundBasicColor) {
        this.f_backgroundBasicColor := l_backgroundBasicColor
    }
}


