; Generated Code Do Not Modify
; package org.allbinary.game.physics.velocity

class VelocityProperties extends BasicVelocityProperties {
    static jinterfaces := " VelocityInterface "
    f_maxForwardVelocity := 0
    f_maxReverseVelocity := 0
    static f_NULL_VELOCITY_PROPERTIES := JNull

    static __New() {
        if (this.Prototype.__Class != "VelocityProperties")
            return
        VelocityProperties.f_NULL_VELOCITY_PROPERTIES := VelocityProperties().jinit_VelocityProperties_2(0, 0)
    }

    initFields_VelocityProperties() {
    }
    jinit_VelocityProperties_2(l_maxForwardVelocity, l_maxReverseVelocity) {
        this.jinit_BasicVelocityProperties_0()
        this.initFields_VelocityProperties()
        this.setMaxForwardVelocity_1(l_maxForwardVelocity)
        this.setMaxReverseVelocity_1(l_maxReverseVelocity)
        return this
    }
    getMaxForwardVelocity_0() {
        return this.f_maxForwardVelocity
    }
    setMaxForwardVelocity_1(l_maxForwardVelocity) {
        this.f_maxForwardVelocity := l_maxForwardVelocity
    }
    getMaxReverseVelocity_0() {
        return this.f_maxReverseVelocity
    }
    setMaxReverseVelocity_1(l_maxReverseVelocity) {
        this.f_maxReverseVelocity := l_maxReverseVelocity
    }
    limitMaxXYForwardVelocity_0() {
        this.limitMaxXYVelocity_1(this.getMaxForwardVelocity_0())
    }
    limitMaxXYReverseVelocity_0() {
        this.limitMaxXYVelocity_1(this.getMaxReverseVelocity_0())
    }
    limitMaxYForwardVelocity_0() {
        this.limitMaxYVelocity_1(this.getMaxForwardVelocity_0())
    }
    limitMaxYReverseVelocity_0() {
        this.limitMaxYVelocity_1(this.getMaxReverseVelocity_0())
    }
    limitMaxXForwardVelocity_0() {
        this.limitMaxXVelocity_1(this.getMaxForwardVelocity_0())
    }
    limitMaxXReverseVelocity_0() {
        this.limitMaxXVelocity_1(this.getMaxReverseVelocity_0())
    }
    isOverXYMaxForwardVelocity_0() {
        return this.isOverXYMaxVelocity_1(this.getMaxForwardVelocity_0())
    }
    isOverXYMaxReverseVelocity_0() {
        return this.isOverXYMaxVelocity_1(this.getMaxReverseVelocity_0())
    }
    limitXYToForwardAndReverseMaxVelocity_0() {
        this.limitMaxXYForwardVelocity_0()
        this.limitMaxXYReverseVelocity_0()
    }
    limitMaxXYVelocity_1(l_maxVelocity) {
        this.limitMaxXVelocity_1(l_maxVelocity)
        this.limitMaxYVelocity_1(l_maxVelocity)
    }
    limitMaxPositiveYVelocity_1(l_maxVelocity) {
        if ((this.f_velocityYBasicDecimal.getUnscaled_0() > l_maxVelocity)) {
            this.f_velocityYBasicDecimal.setint_1(l_maxVelocity)
        }
    }
    limitMaxNegativeYVelocity_1(l_maxVelocity) {
        if ((this.f_velocityYBasicDecimal.getUnscaled_0() < JR.i32(-(l_maxVelocity)))) {
            this.f_velocityYBasicDecimal.setint_1(JR.i32(-(l_maxVelocity)))
        }
    }
    limitMaxYVelocity_1(l_maxVelocity) {
        this.limitMaxPositiveYVelocity_1(l_maxVelocity)
        this.limitMaxNegativeYVelocity_1(l_maxVelocity)
    }
    limitMaxXVelocity_1(l_maxVelocity) {
        if ((this.f_velocityXBasicDecimal.getUnscaled_0() > l_maxVelocity)) {
            this.f_velocityXBasicDecimal.setint_1(l_maxVelocity)
        }
        if ((this.f_velocityXBasicDecimal.getUnscaled_0() < JR.i32(-(l_maxVelocity)))) {
            this.f_velocityXBasicDecimal.setint_1(JR.i32(-(l_maxVelocity)))
        }
    }
    isOverXYMaxVelocity_1(l_maxVelocity) {
        if ((this.f_velocityXBasicDecimal.getUnscaled_0() > l_maxVelocity)) {
            return true
        }
        if ((this.f_velocityXBasicDecimal.getUnscaled_0() < JR.i32(-(l_maxVelocity)))) {
            return true
        }
        if ((this.f_velocityYBasicDecimal.getUnscaled_0() > l_maxVelocity)) {
            return true
        }
        if ((this.f_velocityYBasicDecimal.getUnscaled_0() < JR.i32(-(l_maxVelocity)))) {
            return true
        }
        return false
    }
    setVelocityi_3(l_magnitude, l_angle, l_otherAngle) {
        super.setVelocityi_3(l_magnitude, l_angle, l_otherAngle)
        this.limitXYToForwardAndReverseMaxVelocity_0()
    }
    addVelocityi_3(l_magnitude, l_angle, l_otherAngle) {
        super.addVelocityi_3(l_magnitude, l_angle, l_otherAngle)
        this.limitXYToForwardAndReverseMaxVelocity_0()
    }
}


