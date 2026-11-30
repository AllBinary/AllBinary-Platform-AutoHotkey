; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class CharacterFrictionProperties extends FrictionProperties {
    f_WATER_FRICTION_NOMINATOR := 0
    f_AIR_FRICTION_NOMINATOR := 0
    f_COLLISION_FRICTION_NOMINATOR := 0

    initFields_CharacterFrictionProperties() {
    }
    jinit_CharacterFrictionProperties_3(l_airFriction, l_waterFriction, l_collisionFriction) {
        this.jinit_FrictionProperties_0()
        this.initFields_CharacterFrictionProperties()
        this.f_AIR_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_airFriction)
        this.f_COLLISION_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_collisionFriction)
        this.f_WATER_FRICTION_NOMINATOR := JR.i32(FrictionData.getFrictionDenominator_0() - l_waterFriction)
        return this
    }
    getWATER_FRICTION_NOMINATOR_0() {
        return this.f_WATER_FRICTION_NOMINATOR
    }
    getAIR_FRICTION_NOMINATOR_0() {
        return this.f_AIR_FRICTION_NOMINATOR
    }
    getCOLLISION_FRICTION_NOMINATOR_0() {
        return this.f_COLLISION_FRICTION_NOMINATOR
    }
}


