; Generated Code Do Not Modify
; package org.allbinary.game.layer

class Driver extends JObject {
    f_turnSpeed := JNull
    f_trackPathSelectionSkill := JNull
    f_aggression := JNull
    static f_NULL_DRIVER := JNull

    static __New() {
        if (this.Prototype.__Class != "Driver")
            return
        Driver.f_NULL_DRIVER := Driver().jinit_Driver_3(SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), Aggression().jinit_Aggression_3(SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)))
    }

    initFields_Driver() {
        this.f_turnSpeed := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
        this.f_trackPathSelectionSkill := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    }
    jinit_Driver_3(l_turnSpeed, l_trackPathSelectionSkill, l_aggression) {
        this.jinit_JObject_0()
        this.initFields_Driver()
        this.setTurnSpeed_1(l_turnSpeed)
        this.setTrackPathSelectionSkill_1(l_trackPathSelectionSkill)
        this.f_aggression := l_aggression
        return this
    }
    getTurnSpeed_0() {
        return this.f_turnSpeed
    }
    setTurnSpeed_1(l_turnSpeed) {
        this.f_turnSpeed := l_turnSpeed
    }
    getTrackPathSelectionSkill_0() {
        return this.f_trackPathSelectionSkill
    }
    setTrackPathSelectionSkill_1(l_trackPathSelectionSkill) {
        this.f_trackPathSelectionSkill := l_trackPathSelectionSkill
    }
    getAggression_0() {
        return this.f_aggression
    }
    setAggression_1(l_aggression) {
        this.f_aggression := l_aggression
    }
}


