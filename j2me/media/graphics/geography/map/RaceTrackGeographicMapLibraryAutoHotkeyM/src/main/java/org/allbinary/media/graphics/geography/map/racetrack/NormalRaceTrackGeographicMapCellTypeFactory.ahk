; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class NormalRaceTrackGeographicMapCellTypeFactory extends RaceTrackGeographicMapCellTypeFactory {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "NormalRaceTrackGeographicMapCellTypeFactory")
            return
        NormalRaceTrackGeographicMapCellTypeFactory.f_instanceC := NormalRaceTrackGeographicMapCellTypeFactory().jinit_NormalRaceTrackGeographicMapCellTypeFactory_0()
    }

    initFields_NormalRaceTrackGeographicMapCellTypeFactory() {
    }
    static getInstance_0() {
        return NormalRaceTrackGeographicMapCellTypeFactory.f_instanceC
    }
    jinit_NormalRaceTrackGeographicMapCellTypeFactory_0() {
        this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        this.initFields_NormalRaceTrackGeographicMapCellTypeFactory()
        this.f_EMPTY_CELL_TYPE := EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().f_EMPTY_CELL_TYPE
        this.f_EASY_CELL_TYPE := this.f_EMPTY_CELL_TYPE
        this.f_FINISH_LINE_ROAD_CELL_TYPE := this.f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return this
    }
}


