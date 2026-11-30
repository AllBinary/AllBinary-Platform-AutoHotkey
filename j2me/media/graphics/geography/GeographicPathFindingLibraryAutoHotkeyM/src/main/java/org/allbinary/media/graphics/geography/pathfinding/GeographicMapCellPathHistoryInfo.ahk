; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.pathfinding

class GeographicMapCellPathHistoryInfo extends JObject {
    f_previousGeographicMapCellPosition := JNull
    f_previousOnPathGeographicMapCellPosition := JNull
    f_nextUnvisitedOnPathGeographicMapCellPosition := JNull
    f_nextOnPathGeographicMapCellPosition := JNull
    f_nextChosenOnPathGeographicMapCellPosition := JNull

    initFields_GeographicMapCellPathHistoryInfo() {
        this.f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_previousOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_nextUnvisitedOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_nextOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        this.f_nextChosenOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory.f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }

    jinit_GeographicMapCellPathHistoryInfo_0() {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellPathHistoryInfo()
        return this
    }
    getPreviousGeographicMapCellPosition_0() {
        return this.f_previousGeographicMapCellPosition
    }
    setPreviousGeographicMapCellPosition_1(l_previousGeographicMapCellPosition) {
        this.f_previousGeographicMapCellPosition := l_previousGeographicMapCellPosition
    }
    getPreviousOnPathGeographicMapCellPosition_0() {
        return this.f_previousOnPathGeographicMapCellPosition
    }
    setPreviousOnPathGeographicMapCellPosition_1(l_previousOnPathGeographicMapCellPosition) {
        this.f_previousOnPathGeographicMapCellPosition := l_previousOnPathGeographicMapCellPosition
    }
    getNextUnvisitedOnPathGeographicMapCellPosition_0() {
        return this.f_nextUnvisitedOnPathGeographicMapCellPosition
    }
    setNextUnvisitedOnPathGeographicMapCellPosition_1(l_nextUnvisitedOnPathGeographicMapCellPosition) {
        this.f_nextUnvisitedOnPathGeographicMapCellPosition := l_nextUnvisitedOnPathGeographicMapCellPosition
    }
    getNextOnPathGeographicMapCellPosition_0() {
        return this.f_nextOnPathGeographicMapCellPosition
    }
    setNextOnPathGeographicMapCellPosition_1(l_nextOnPathGeographicMapCellPosition) {
        this.f_nextOnPathGeographicMapCellPosition := l_nextOnPathGeographicMapCellPosition
    }
    getNextChosenOnPathGeographicMapCellPosition_0() {
        return this.f_nextChosenOnPathGeographicMapCellPosition
    }
    setNextChosenOnPathGeographicMapCellPosition_1(l_nextChosenOnPathGeographicMapCellPosition) {
        this.f_nextChosenOnPathGeographicMapCellPosition := l_nextChosenOnPathGeographicMapCellPosition
    }
}


