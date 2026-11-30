; Generated Code Do Not Modify
; package org.allbinary.game.physics.acceleration

class GravityUtil extends JObject {
    f_GAME_GRAVITY_VELOCITY := 0
    f_MAX_GAME_VELOCITY := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GravityUtil")
            return
        GravityUtil.f_instance := GravityUtil().jinit_GravityUtil_0()
    }

    initFields_GravityUtil() {
        this.f_GAME_GRAVITY_VELOCITY := 1800
        this.f_MAX_GAME_VELOCITY := 18000
    }

    jinit_GravityUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GravityUtil()
        return this
    }
    static getInstance_0() {
        return GravityUtil.f_instance
    }
    process_2(l_velocityProperties, l_customGravity) {
        l_velocityProperties.getVelocityYBasicDecimalP_0().addint_1(l_customGravity)
    }
}


