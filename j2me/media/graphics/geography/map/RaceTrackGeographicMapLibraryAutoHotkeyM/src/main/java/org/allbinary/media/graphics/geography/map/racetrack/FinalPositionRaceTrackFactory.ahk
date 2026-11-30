; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class FinalPositionRaceTrackFactory extends JObject {
    static f_FIRST_POSITION := 1
    static f_index := 0

    static __New() {
        if (this.Prototype.__Class != "FinalPositionRaceTrackFactory")
            return
        FinalPositionRaceTrackFactory.f_index := FinalPositionRaceTrackFactory.f_FIRST_POSITION
    }

    initFields_FinalPositionRaceTrackFactory() {
    }
    jinit_FinalPositionRaceTrackFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FinalPositionRaceTrackFactory()
        return this
    }
    static getInstance_0() {
        return (FinalPositionRaceTrackFactory.f_index++)
    }
    static reset_0() {
        FinalPositionRaceTrackFactory.f_index := FinalPositionRaceTrackFactory.f_FIRST_POSITION
    }
}


