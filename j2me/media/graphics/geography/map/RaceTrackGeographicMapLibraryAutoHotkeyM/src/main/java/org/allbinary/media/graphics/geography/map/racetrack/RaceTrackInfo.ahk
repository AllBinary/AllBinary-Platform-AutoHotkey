; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackInfo extends JObject {
    f_id := JNull
    f_name := JNull
    f_raceTrackFrictionProperties := JNull
    f_foregroundBasicColor := JNull
    f_backgroundBasicColor := JNull
    f_qualifyTime := 0
    f_worstContinuePosition := 0
    f_totalLaps := 0

    initFields_RaceTrackInfo() {
    }
    jinit_RaceTrackInfo_8(l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps) {
        this.jinit_JObject_0()
        this.initFields_RaceTrackInfo()
        this.f_id := l_id
        this.f_name := l_name
        this.f_raceTrackFrictionProperties := l_raceTrackFrictionProperties
        this.f_backgroundBasicColor := l_backgroundBasicColor
        this.f_foregroundBasicColor := l_foregroundBasicColor
        this.f_qualifyTime := l_qualifyTime
        this.f_worstContinuePosition := l_worstContinuePosition
        this.f_totalLaps := l_totalLaps
        return this
    }
    getId_0() {
        return this.f_id
    }
    setId_1(l_id) {
        this.f_id := l_id
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getQualifyTime_0() {
        return this.f_qualifyTime
    }
    setQualifyTime_1(l_qualifyTime) {
        this.f_qualifyTime := l_qualifyTime
    }
    getWorstContinuePosition_0() {
        return this.f_worstContinuePosition
    }
    setWorstContinuePosition_1(l_worstContinuePosition) {
        this.f_worstContinuePosition := l_worstContinuePosition
    }
    getTotalLaps_0() {
        return this.f_totalLaps
    }
    setTotalLaps_1(l_totalLaps) {
        this.f_totalLaps := l_totalLaps
    }
    getForegroundBasicColor_0() {
        return this.f_foregroundBasicColor
    }
    setForegroundBasicColor_1(l_foregroundBasicColor) {
        this.f_foregroundBasicColor := l_foregroundBasicColor
    }
    getBackgroundBasicColor_0() {
        return this.f_backgroundBasicColor
    }
    setBackgroundBasicColor_1(l_backgroundBasicColor) {
        this.f_backgroundBasicColor := l_backgroundBasicColor
    }
    getRaceTrackFrictionProperties_0() {
        return this.f_raceTrackFrictionProperties
    }
    setRaceTrackFrictionProperties_1(l_raceTrackFrictionProperties) {
        this.f_raceTrackFrictionProperties := l_raceTrackFrictionProperties
    }
}


