; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionTracking extends JObject {
    f_currentGeographicMapCellPosition := JNull
    f_previousGeographicMapCellPosition := JNull
    f_newGeographicMapCellPosition := JNull
    f_currentCellType := JNull

    initFields_GeographicMapCellPositionTracking() {
        this.f_currentGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_newGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_currentCellType := GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
    }
    jinit_GeographicMapCellPositionTracking_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellPositionTracking()
        return this
    }
    getCurrentOverCellType_1(l_geographicMap) {
        l_geographicMapCellPosition := this.f_currentGeographicMapCellPosition
        if ((!JR.eq(l_geographicMapCellPosition, this.f_previousGeographicMapCellPosition))) {
            this.f_currentCellType := l_geographicMap.getCellTypeAt_1(l_geographicMapCellPosition)
        }
        return this.f_currentCellType
    }
    updateStart_2(l_gameCanvasInterface, l_layer) {
        if ((!JR.eq(l_gameCanvasInterface, SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            l_geographicMapCompositeInterface := l_gameCanvasInterface.getLayerManager_0()
            l_geographicMapInterface := l_geographicMapCompositeInterface.getGeographicMapInterface_0()[1]
            this.f_newGeographicMapCellPosition := l_geographicMapInterface.getCellPositionAtXY_2(JR.i32(l_layer.getXP_0() + l_layer.getHalfWidth_0()), JR.i32(l_layer.getYP_0() + l_layer.getHalfHeight_0()))
            if ((!JR.eq(this.f_newGeographicMapCellPosition, this.f_currentGeographicMapCellPosition))) {
                this.f_currentGeographicMapCellPosition := this.f_newGeographicMapCellPosition
                return true
            }
        }
        return false
    }
    updateEnd_0() {
        if ((!JR.eq(this.f_currentGeographicMapCellPosition, this.f_previousGeographicMapCellPosition))) {
            this.f_previousGeographicMapCellPosition := this.f_currentGeographicMapCellPosition
            return true
        }
        return false
    }
    getPreviousGeographicMapCellPosition_0() {
        return this.f_previousGeographicMapCellPosition
    }
    getCurrentGeographicMapCellPosition_0() {
        return this.f_currentGeographicMapCellPosition
    }
}


