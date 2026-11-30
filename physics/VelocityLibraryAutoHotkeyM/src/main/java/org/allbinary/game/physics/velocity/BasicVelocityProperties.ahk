; Generated Code Do Not Modify
; package org.allbinary.game.physics.velocity

class BasicVelocityProperties extends JObject {
    static jinterfaces := " BasicVelocityInterface "
    f_logUtil := JNull
    f_velocityXBasicDecimal := JNull
    f_velocityYBasicDecimal := JNull
    f_velocityZBasicDecimal := JNull
    f_axisMathVectorUtil := JNull
    f_directionUtil := JNull

    initFields_BasicVelocityProperties() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_axisMathVectorUtil := AxisMathVectorUtil.getInstance_0()
        this.f_directionUtil := DirectionUtil.getInstance_0()
    }
    jinit_BasicVelocityProperties_0() {
        this.jinit_JObject_0()
        this.initFields_BasicVelocityProperties()
        this.f_velocityXBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_velocityYBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_velocityZBasicDecimal := BasicDecimal().jinit_BasicDecimal_1(0)
        return this
    }
    zero_0() {
        this.f_velocityXBasicDecimal.setint_1(0)
        this.f_velocityYBasicDecimal.setint_1(0)
        this.f_velocityZBasicDecimal.setint_1(0)
    }
    getVelocityXBasicDecimalP_0() {
        return this.f_velocityXBasicDecimal
    }
    getVelocityYBasicDecimalP_0() {
        return this.f_velocityYBasicDecimal
    }
    getVelocityZBasicDecimalP_0() {
        return this.f_velocityZBasicDecimal
    }
    setVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection) {
        l_angle := this.f_directionUtil.getAngle_1(l_direction)
        l_otherAngle := this.f_directionUtil.getAngle_1(l_otherDirection)
        this.setVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle)
    }
    setVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection) {
        l_angle := this.f_directionUtil.getAngle_1(l_direction)
        l_otherAngle := this.f_directionUtil.getAngle_1(l_otherDirection)
        this.setVelocity_3(l_magnitude, l_angle, l_otherAngle)
    }
    addVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection) {
        l_angle := this.f_directionUtil.getAngle_1(l_direction)
        l_otherAngle := this.f_directionUtil.getAngle_1(l_otherDirection)
        this.addVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle)
    }
    addVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection) {
        l_angle := this.f_directionUtil.getAngle_1(l_direction)
        l_otherAngle := this.f_directionUtil.getAngle_1(l_otherDirection)
        this.addVelocity_3(l_magnitude, l_angle, l_otherAngle)
    }
    setVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle) {
        l_magnitude := l_magnitudeBasicDecimal.getUnscaled_0()
        this.setVelocity_3(l_magnitude, l_angle, l_otherAngle)
    }
    addVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle) {
        l_magnitude := l_magnitudeBasicDecimal.getUnscaled_0()
        this.addVelocity_3(l_magnitude, l_angle, l_otherAngle)
    }
    setVelocity_3(l_magnitude, l_angle, l_otherAngle) {
        this.setVelocityi_3(l_magnitude, l_angle.getValue_0(), l_otherAngle.getValue_0())
    }
    addVelocity_3(l_magnitude, l_angle, l_otherAngle) {
        this.addVelocityi_3(l_magnitude, l_angle.getValue_0(), l_otherAngle.getValue_0())
    }
    setVelocityi_3(l_magnitude, l_angle, l_otherAngle) {
        l_xVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateX_2(l_magnitude, l_angle), this.f_velocityXBasicDecimal.getScaledFactorValue_0()))
        l_yVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateY_2(l_magnitude, l_angle), this.f_velocityYBasicDecimal.getScaledFactorValue_0()))
        l_zVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateZ_2(l_magnitude, l_otherAngle), this.f_velocityZBasicDecimal.getScaledFactorValue_0()))
        this.f_velocityXBasicDecimal.setlong_1(l_xVector)
        this.f_velocityYBasicDecimal.setlong_1(l_yVector)
        this.f_velocityZBasicDecimal.setlong_1(l_zVector)
    }
    addVelocityi_3(l_magnitude, l_angle, l_otherAngle) {
        l_xVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateX_2(l_magnitude, l_angle), this.f_velocityXBasicDecimal.getScaledFactorValue_0()))
        l_yVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateY_2(l_magnitude, l_angle), this.f_velocityYBasicDecimal.getScaledFactorValue_0()))
        l_zVector := (JR.ldiv(this.f_axisMathVectorUtil.calculateZ_2(l_magnitude, l_otherAngle), this.f_velocityZBasicDecimal.getScaledFactorValue_0()))
        this.f_velocityXBasicDecimal.addlong_1(l_xVector)
        this.f_velocityYBasicDecimal.addlong_1(l_yVector)
        this.f_velocityZBasicDecimal.addlong_1(l_zVector)
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_positionStrings := PositionStrings.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1("Velocity ")
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_velocityXBasicDecimal))
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_velocityYBasicDecimal))
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.append_1(l_stringUtil.toString_1(this.f_velocityZBasicDecimal))
        return l_stringBuffer.toString_0()
    }
}


