; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class BasicGravityConstantVelocityMovement extends BasicConstantVelocityMovement {
    f_gravityUtil := JNull

    initFields_BasicGravityConstantVelocityMovement() {
        this.f_gravityUtil := GravityUtil.getInstance_0()
    }
    jinit_BasicGravityConstantVelocityMovement_1(l_speedBasicDecimal) {
        this.jinit_BasicConstantVelocityMovement_2(l_speedBasicDecimal, VelocityProperties().jinit_VelocityProperties_2(JR.i32(l_speedBasicDecimal.getUnscaled_0()), JR.i32(l_speedBasicDecimal.getUnscaled_0())))
        this.initFields_BasicGravityConstantVelocityMovement()
        return this
    }
    process_1(l_layer) {
        super.process_1(l_layer)
        this.f_gravityUtil.process_2(this.getVelocityProperties_0(), this.f_gravityUtil.f_GAME_GRAVITY_VELOCITY)
    }
}


