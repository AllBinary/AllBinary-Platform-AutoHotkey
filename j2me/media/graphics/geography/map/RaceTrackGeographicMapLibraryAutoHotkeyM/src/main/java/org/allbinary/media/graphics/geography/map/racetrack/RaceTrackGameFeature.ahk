; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGameFeature extends GameFeature {
    static f_MINI_MAP := JNull
    static f_AUTO_FINISH_AI := JNull

    static __New() {
        if (this.Prototype.__Class != "RaceTrackGameFeature")
            return
        RaceTrackGameFeature.f_MINI_MAP := RaceTrackGameFeature().jinit_RaceTrackGameFeature_1("Mini Map")
        RaceTrackGameFeature.f_AUTO_FINISH_AI := RaceTrackGameFeature().jinit_RaceTrackGameFeature_1("Auto Finish AI")
    }

    initFields_RaceTrackGameFeature() {
    }
    jinit_RaceTrackGameFeature_1(l_name) {
        this.jinit_GameFeature_1(l_name)
        this.initFields_RaceTrackGameFeature()
        return this
    }
}


