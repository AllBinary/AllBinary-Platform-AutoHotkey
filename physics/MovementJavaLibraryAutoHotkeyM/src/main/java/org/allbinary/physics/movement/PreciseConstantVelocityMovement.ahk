; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class PreciseConstantVelocityMovement extends BasicConstantVelocityMovement {
    f_accumulatedX := 0
    f_accumulatedY := 0
    f_accumulatedZ := 0
    f_factorValue := 0

    initFields_PreciseConstantVelocityMovement() {
        this.f_factorValue := ScaleFactorFactory.getInstance_0().f_DEFAULT_SCALE_VALUE
    }
    jinit_PreciseConstantVelocityMovement_2(l_basicDecimal, l_velocityProperties) {
        this.jinit_BasicConstantVelocityMovement_2(l_basicDecimal, l_velocityProperties)
        this.initFields_PreciseConstantVelocityMovement()
        return this
    }
    init_3(l_speedBasicDecimal, l_angle, l_otherAngle) {
    }
    process_1(l_layer) {
        l_mathUtil := MathUtil.getInstance_0()
        l_velocityProperties := this.getVelocityProperties_0()
        this.f_accumulatedX := JR.i32(((this.f_accumulatedX + l_velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0())))
        this.f_accumulatedY := JR.i32(((this.f_accumulatedY + l_velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0())))
        this.f_accumulatedZ := JR.i32(((this.f_accumulatedZ + l_velocityProperties.getVelocityZBasicDecimalP_0().getUnscaled_0())))
        l_layer.moveDXYZ_3(JR.idiv(this.f_accumulatedX, this.f_factorValue), JR.idiv(this.f_accumulatedY, this.f_factorValue), JR.idiv(this.f_accumulatedZ, this.f_factorValue))
        if ((l_mathUtil.abs_1(this.f_accumulatedX) > this.f_factorValue)) {
            this.f_accumulatedX := 0
        }
        if ((l_mathUtil.abs_1(this.f_accumulatedY) > this.f_factorValue)) {
            this.f_accumulatedY := 0
        }
        if ((l_mathUtil.abs_1(this.f_accumulatedZ) > this.f_factorValue)) {
            this.f_accumulatedZ := 0
        }
    }
}


