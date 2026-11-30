; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackData extends JObject {
    f_tileSetImage := JNull
    f_miniTileSetImage := JNull
    f_cellWidth := 0
    f_cellHeight := 0
    f_miniCellWidth := 0
    f_miniCellHeight := 0
    f_mapArray := JNull
    f_cellTypeIdToGeographicMapCellTypeArray := JNull
    f_NO_OVER_PASSES_ARRAY := JNull
    f_overPassGeographicMapCellPositionArray := JNull
    f_id := JNull

    initFields_RaceTrackData() {
        this.f_tileSetImage := NullImage.f_NULL_IMAGE
        this.f_miniTileSetImage := NullImage.f_NULL_IMAGE
        this.f_cellWidth := 0
        this.f_cellHeight := 0
        this.f_miniCellWidth := 0
        this.f_miniCellHeight := 0
        this.f_mapArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY
        this.f_cellTypeIdToGeographicMapCellTypeArray := NullUtil.getInstance_0().f_NULL_INT_ARRAY
        this.f_NO_OVER_PASSES_ARRAY := JR.newArray(0, JNull)
        this.f_overPassGeographicMapCellPositionArray := this.f_NO_OVER_PASSES_ARRAY
    }
    jinit_RaceTrackData_7(l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray) {
        this.jinit_JObject_0()
        this.initFields_RaceTrackData()
        this.f_id := l_id
        this.f_cellWidth := l_cellWidth
        this.f_cellHeight := l_cellHeight
        this.f_miniCellWidth := l_miniCellWidth
        this.f_miniCellHeight := l_miniCellHeight
        this.f_mapArray := l_mapArray
        this.f_cellTypeIdToGeographicMapCellTypeArray := l_cellTypeIdToGeographicMapCellTypeArray
        return this
    }
    setMapArray_1(l_mapArray) {
        this.f_mapArray := l_mapArray
    }
    getMapArray_0() {
        return this.f_mapArray
    }
    setCellTypeIdToGeographicMapCellTypeArray_1(l_cellTypeIdToGeographicMapCellTypeArray) {
        this.f_cellTypeIdToGeographicMapCellTypeArray := l_cellTypeIdToGeographicMapCellTypeArray
    }
    getCellTypeIdToGeographicMapCellTypeArray_0() {
        return this.f_cellTypeIdToGeographicMapCellTypeArray
    }
    setCellWidth_1(l_cellWidth) {
        this.f_cellWidth := l_cellWidth
    }
    getCellWidth_0() {
        return this.f_cellWidth
    }
    setCellHeight_1(l_cellHeight) {
        this.f_cellHeight := l_cellHeight
    }
    getCellHeight_0() {
        return this.f_cellHeight
    }
    getOverPassGeographicMapCellPositionArray_0() {
        return this.f_overPassGeographicMapCellPositionArray
    }
    setOverPassGeographicMapCellPositionArray_1(l_overPassGeographicMapCellPositionArray) {
        this.f_overPassGeographicMapCellPositionArray := l_overPassGeographicMapCellPositionArray
    }
    getTileSetImage_0() {
        return this.f_tileSetImage
    }
    setTileSetImage_1(l_tileSetImage) {
        this.f_tileSetImage := l_tileSetImage
    }
    getMiniTileSetImage_0() {
        return this.f_miniTileSetImage
    }
    setMiniTileSetImage_1(l_miniTileSetImage) {
        this.f_miniTileSetImage := l_miniTileSetImage
    }
    getMiniCellWidth_0() {
        return this.f_miniCellWidth
    }
    setMiniCellWidth_1(l_miniCellWidth) {
        this.f_miniCellWidth := l_miniCellWidth
    }
    getMiniCellHeight_0() {
        return this.f_miniCellHeight
    }
    setMiniCellHeight_1(l_miniCellHeight) {
        this.f_miniCellHeight := l_miniCellHeight
    }
    setId_1(l_id) {
        this.f_id := l_id
    }
    getId_0() {
        return this.f_id
    }
}


