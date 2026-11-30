; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class EmptyRaceRaceTrackGeographicMapCellTypeFactory extends RaceTrackGeographicMapCellTypeFactory {
    static f_instanceC := JNull

    static __New() {
        if (this.Prototype.__Class != "EmptyRaceRaceTrackGeographicMapCellTypeFactory")
            return
        EmptyRaceRaceTrackGeographicMapCellTypeFactory.f_instanceC := EmptyRaceRaceTrackGeographicMapCellTypeFactory().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0()
    }

    initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
    }
    static getInstance_0() {
        return EmptyRaceRaceTrackGeographicMapCellTypeFactory.f_instanceC
    }
    jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0() {
        this.jinit_RaceTrackGeographicMapCellTypeFactory_0()
        this.initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_EMPTY_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(l_commonStrings.f_EMPTY, 0, PathFindingNodeCostInfoData.getInstance_0().f_MAX_NODE_COST, 1)
        this.f_EASY_CELL_TYPE := RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Easy", 19, 1, 0)
        this.f_FINISH_LINE_ROAD_CELL_TYPE := this.f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        return this
    }
}


