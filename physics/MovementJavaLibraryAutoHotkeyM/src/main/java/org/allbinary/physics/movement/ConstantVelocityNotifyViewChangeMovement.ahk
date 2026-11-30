; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class ConstantVelocityNotifyViewChangeMovement extends Movement {
    f_basicVelocityProperties := JNull
    f_speedBasicDecimal := JNull
    f_axisMathVectorUtil := JNull

    initFields_ConstantVelocityNotifyViewChangeMovement() {
        this.f_axisMathVectorUtil := AxisMathVectorUtil.getInstance_0()
    }
    jinit_ConstantVelocityNotifyViewChangeMovement_0() {
        this.jinit_Movement_0()
        this.initFields_ConstantVelocityNotifyViewChangeMovement()
        this.f_speedBasicDecimal := BasicDecimal.f_ZERO_BIGDECIMAL
        this.f_basicVelocityProperties := BasicVelocityProperties().jinit_BasicVelocityProperties_0()
        return this
    }
    init_3(l_speedBasicDecimal, l_angle, l_otherAngle) {
        this.f_speedBasicDecimal := l_speedBasicDecimal
        l_angleFactory := AngleFactory.getInstance_0()
        this.f_basicVelocityProperties.setVelocityWithBigDecimal_3(l_speedBasicDecimal, l_angleFactory.getAt_1(l_angle), l_angleFactory.getAt_1(l_otherAngle))
    }
    moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle) {
        l_scaleFactorValue := this.f_speedBasicDecimal.getScaledFactorValue_0()
        l_xVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateX_2(l_radius, l_angle), l_scaleFactorValue)))
        l_yVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateY_2(l_radius, l_angle), l_scaleFactorValue)))
        l_zVector := JR.i32((JR.ldiv(this.f_axisMathVectorUtil.calculateZ_2(l_radius, l_otherAngle), l_scaleFactorValue)))
        l_layer.moveDXYZ_3(l_xVector, l_yVector, l_zVector)
    }
    process_1(l_layer) {
        l_x := this.f_basicVelocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()
        l_y := this.f_basicVelocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()
        l_z := this.f_basicVelocityProperties.getVelocityZBasicDecimalP_0().getScaled_0()
        l_layer.moveDXYZ_3(l_x, l_y, l_z)
        if ((((l_x != 0) || (l_y != 0)) || (l_z != 0))) {
            l_layer.onViewPositionChangeEvent_0()
        }
    }
    stop_0() {
        this.f_basicVelocityProperties.zero_0()
    }
}


