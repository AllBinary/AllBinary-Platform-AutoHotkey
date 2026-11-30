; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class BasicConstantVelocityMovement extends Movement {
    static jinterfaces := " VelocityInterfaceCompositeInterface "
    f_velocityProperties := JNull
    f_speedBasicDecimal := JNull
    f_axisMathVectorUtil := JNull

    initFields_BasicConstantVelocityMovement() {
        this.f_speedBasicDecimal := BasicDecimal.f_ZERO_BIGDECIMAL
        this.f_axisMathVectorUtil := AxisMathVectorUtil.getInstance_0()
    }
    jinit_BasicConstantVelocityMovement_2(l_basicDecimal, l_velocityProperties) {
        this.jinit_Movement_0()
        this.initFields_BasicConstantVelocityMovement()
        this.setSpeedBasicDecimal_1(l_basicDecimal)
        this.f_velocityProperties := l_velocityProperties
        return this
    }
    init_3(l_speedBasicDecimal, l_angle, l_otherAngle) {
        this.f_speedBasicDecimal := l_speedBasicDecimal
        l_angleFactory := AngleFactory.getInstance_0()
        this.f_velocityProperties.setVelocityWithBigDecimal_3(l_speedBasicDecimal, l_angleFactory.getAt_1(l_angle), l_angleFactory.getAt_1(l_otherAngle))
    }
    moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle) {
        l_scaleFactorValue := this.f_speedBasicDecimal.getScaledFactorValue_0()
        l_xVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateX_2(l_radius, l_angle), l_scaleFactorValue)))
        l_yVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateY_2(l_radius, l_angle), l_scaleFactorValue)))
        l_zVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateZ_2(l_radius, l_otherAngle), l_scaleFactorValue)))
        l_layer.moveDXYZ_3(l_xVector, l_yVector, l_zVector)
    }
    process_1(l_layer) {
        l_layer.moveDXYZ_3(this.f_velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0(), this.f_velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0(), this.f_velocityProperties.getVelocityZBasicDecimalP_0().getScaled_0())
    }
    toString_0() {
        return this.f_velocityProperties.toString_0()
    }
    stop_0() {
        this.f_velocityProperties.zero_0()
    }
    getVelocityProperties_0() {
        return this.f_velocityProperties
    }
    setVelocityProperties_1(l_velocityProperties) {
        this.f_velocityProperties := l_velocityProperties
    }
    setSpeedBasicDecimal_1(l_speedBasicDecimal) {
        this.f_speedBasicDecimal := l_speedBasicDecimal
    }
    getSpeedBasicDecimal_0() {
        return this.f_speedBasicDecimal
    }
}


