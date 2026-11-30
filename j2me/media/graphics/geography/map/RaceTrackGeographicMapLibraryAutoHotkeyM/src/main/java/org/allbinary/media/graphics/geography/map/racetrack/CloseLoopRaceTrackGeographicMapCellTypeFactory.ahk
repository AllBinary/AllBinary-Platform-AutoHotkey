; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class CloseLoopRaceTrackGeographicMapCellTypeFactory extends RaceTrackGeographicMapCellTypeFactory {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "CloseLoopRaceTrackGeographicMapCellTypeFactory")
            return
        CloseLoopRaceTrackGeographicMapCellTypeFactory.f_instanceC := CloseLoopRaceTrackGeographicMapCellTypeFactory().jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0()
    }

    initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory() {
    }
    static getInstance_0() {
        return CloseLoopRaceTrackGeographicMapCellTypeFactory.f_instanceC
    }
    jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0() {
        this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        this.initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory()
        this.f_EMPTY_CELL_TYPE := EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().f_EMPTY_CELL_TYPE
        this.f_EASY_CELL_TYPE := this.f_EMPTY_CELL_TYPE
        this.f_FINISH_LINE_ROAD_CELL_TYPE := this.f_START_LINE_ROAD_CELL_TYPE
        return this
    }
}


