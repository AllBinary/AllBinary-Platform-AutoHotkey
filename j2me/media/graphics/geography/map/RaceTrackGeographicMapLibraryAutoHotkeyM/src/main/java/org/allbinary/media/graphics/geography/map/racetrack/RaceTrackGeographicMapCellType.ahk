; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellType extends GeographicMapCellType {
    f_name := JNull
    f_travelCost := 0

    initFields_RaceTrackGeographicMapCellType() {
    }
    jinit_RaceTrackGeographicMapCellType_4(l_name, l_type, l_travelCost, l_reset) {
        this.jinit_GeographicMapCellType_2(l_type, l_reset)
        this.initFields_RaceTrackGeographicMapCellType()
        this.f_name := l_name
        this.f_travelCost := l_travelCost
        return this
    }
    getTravelCost_0() {
        return this.f_travelCost
    }
}


