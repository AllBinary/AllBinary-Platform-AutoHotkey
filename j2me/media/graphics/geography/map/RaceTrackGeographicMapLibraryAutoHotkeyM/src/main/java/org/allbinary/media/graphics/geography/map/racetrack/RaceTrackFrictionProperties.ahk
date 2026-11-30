; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackFrictionProperties extends JObject {
    f_ROAD_FRICTION_NOMINATOR := 0
    f_GROUND_FRICTION_NOMINATOR := 0

    initFields_RaceTrackFrictionProperties() {
    }
    jinit_RaceTrackFrictionProperties_2(l_roadFriction, l_groundFriction) {
        this.jinit_JObject_0()
        this.initFields_RaceTrackFrictionProperties()
        this.f_ROAD_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_roadFriction)
        this.f_GROUND_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_groundFriction)
        return this
    }
    getRoadFrictionNominator_0() {
        return this.f_ROAD_FRICTION_NOMINATOR
    }
    getGroundFrictionNominator_0() {
        return this.f_GROUND_FRICTION_NOMINATOR
    }
}


