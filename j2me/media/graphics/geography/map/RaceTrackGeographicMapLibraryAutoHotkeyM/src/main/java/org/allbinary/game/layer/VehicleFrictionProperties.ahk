; Generated Code Do Not Modify
; package org.allbinary.game.layer

class VehicleFrictionProperties extends FrictionProperties {
    f_TIRE_FRICTION_NOMINATOR := 0
    f_BRAKE_FRICTION_NOMINATOR := 0
    f_AIR_FRICTION_NOMINATOR := 0
    f_CRASH_FRICTION_NOMINATOR := 0

    initFields_VehicleFrictionProperties() {
    }
    jinit_VehicleFrictionProperties_4(l_tireFriction, l_brakeFriction, l_airFriction, l_crashFriction) {
        this.jinit_FrictionProperties_0()
        this.initFields_VehicleFrictionProperties()
        this.f_TIRE_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_tireFriction)
        this.f_BRAKE_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_brakeFriction)
        this.f_AIR_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_airFriction)
        this.f_CRASH_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_crashFriction)
        return this
    }
    getTireFrictionNominator_0() {
        return this.f_TIRE_FRICTION_NOMINATOR
    }
    getBrakeFrictionNominator_0() {
        return this.f_BRAKE_FRICTION_NOMINATOR
    }
    getAirFrictionNominator_0() {
        return this.f_AIR_FRICTION_NOMINATOR
    }
    getCrashFrictionNominator_0() {
        return this.f_CRASH_FRICTION_NOMINATOR
    }
}


