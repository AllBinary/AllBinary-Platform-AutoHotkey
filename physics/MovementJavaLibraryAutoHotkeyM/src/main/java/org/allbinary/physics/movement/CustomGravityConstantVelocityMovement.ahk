; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class CustomGravityConstantVelocityMovement extends BasicConstantVelocityMovement {
    f_customGravity := 0
    f_gravityUtil := JNull

    initFields_CustomGravityConstantVelocityMovement() {
        this.f_gravityUtil := GravityUtil.getInstance_0()
    }
    jinit_CustomGravityConstantVelocityMovement_2(l_speedBasicDecimal, l_customGravity) {
        this.jinit_BasicConstantVelocityMovement_2(l_speedBasicDecimal, VelocityProperties().jinit_VelocityProperties_2(JR.i32(l_speedBasicDecimal.getUnscaled_0()), JR.i32(l_speedBasicDecimal.getUnscaled_0())))
        this.initFields_CustomGravityConstantVelocityMovement()
        this.f_customGravity := l_customGravity
        return this
    }
    process_1(l_layer) {
        super.process_1(l_layer)
        this.f_gravityUtil.process_2(this.getVelocityProperties_0(), this.f_customGravity)
        l_velocityProperties := this.getVelocityProperties_0()
        l_velocityProperties.limitMaxYForwardVelocity_0()
    }
}


