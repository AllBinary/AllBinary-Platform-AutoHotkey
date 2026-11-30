; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackRoadsGeographicMapCellHistoryFactory extends JObject {
    static f_geographicMapCellHistory := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackRoadsGeographicMapCellHistoryFactory")
            return
        RaceTrackRoadsGeographicMapCellHistoryFactory.f_geographicMapCellHistory := GeographicMapCellHistory().jinit_GeographicMapCellHistory_0()
    }

    initFields_RaceTrackRoadsGeographicMapCellHistoryFactory() {
    }
    jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RaceTrackRoadsGeographicMapCellHistoryFactory()
        return this
    }
    static getInstance_0() {
        return RaceTrackRoadsGeographicMapCellHistoryFactory.f_geographicMapCellHistory
    }
}


