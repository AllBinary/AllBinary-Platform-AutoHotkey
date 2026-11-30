; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellTypeFactory extends GeographicMapCellTypeFactory {
    f_EMPTY_CELL_TYPE := JNull
    f_EASY_CELL_TYPE := JNull
    f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := JNull
    f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := JNull
    f_TOP_LEFT_TURN_ROAD_CELL_TYPE := JNull
    f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := JNull
    f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := JNull
    f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := JNull
    f_START_LINE_ROAD_CELL_TYPE := JNull
    f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := JNull
    f_FINISH_LINE_ROAD_CELL_TYPE := JNull
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackGeographicMapCellTypeFactory")
            return
        RaceTrackGeographicMapCellTypeFactory.f_instanceC := RaceTrackGeographicMapCellTypeFactory().jinit_RaceTrackGeographicMapCellTypeFactory_0()
    }

    initFields_RaceTrackGeographicMapCellTypeFactory() {
        this.f_EMPTY_CELL_TYPE := GeographicMapCellType().jinit_GeographicMapCellType_2(0, JR.i32(-(1)))
        this.f_EASY_CELL_TYPE := this.f_EMPTY_CELL_TYPE
        this.f_FINISH_LINE_ROAD_CELL_TYPE := GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
    }
    static getInstance_0() {
        return RaceTrackGeographicMapCellTypeFactory.f_instanceC
    }
    jinit_RaceTrackGeographicMapCellTypeFactory_0() {
        this.jinit_GeographicMapCellTypeFactory_0()
        this.initFields_RaceTrackGeographicMapCellTypeFactory()
        l_raceTrackGeographicMapCellTypes := RaceTrackGeographicMapCellTypes.getInstance_0()
        this.f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        this.f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        this.f_TOP_LEFT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_TOP_LEFT_TURN_ROAD_CELL_TYPE
        this.f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_TOP_RIGHT_TURN_ROAD_CELL_TYPE
        this.f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        this.f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        this.f_START_LINE_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_START_LINE_ROAD_CELL_TYPE
        this.f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes.f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return this
    }
    getStartType_0() {
        return this.f_START_LINE_ROAD_CELL_TYPE.getType_0()
    }
    getEndType_0() {
        return this.f_FINISH_LINE_ROAD_CELL_TYPE.getType_0()
    }
    getEmptyType_0() {
        return this.f_EMPTY_CELL_TYPE.getType_0()
    }
    isPath_1(l_cellType) {
        if (((!JR.eq(l_cellType, this.f_EMPTY_CELL_TYPE)) && (!JR.eq(l_cellType, this.f_EASY_CELL_TYPE)))) {
            return true
        }
        return false
    }
}


