; Generated Code Do Not Modify
; package org.allbinary.game.behavior.topview

class TopViewGameLayerBehavior extends GameLayerBehavior {
    f_maxGravityActionIndex := 0
    f_isJumpAction := false
    f_isJumpOver := false
    f_isFallingWithoutJumpAttempt := false
    f_gravityActionIndex := 0

    initFields_TopViewGameLayerBehavior() {
        this.f_isJumpAction := true
        this.f_isJumpOver := false
        this.f_isFallingWithoutJumpAttempt := false
        this.f_gravityActionIndex := 0
    }
    jinit_TopViewGameLayerBehavior_1(l_maxGravityActionIndex) {
        this.jinit_GameLayerBehavior_0()
        this.initFields_TopViewGameLayerBehavior()
        this.f_maxGravityActionIndex := l_maxGravityActionIndex
        return this
    }
    gravity_0() {
        if ((this.f_gravityActionIndex == 0)) {
            this.f_gravityActionIndex++
            this.f_isFallingWithoutJumpAttempt := true
        }
    }
    land_1(l_velocityProperties) {
        l_velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
        this.landReset_0()
    }
    landReset_0() {
        this.f_gravityActionIndex := 0
        this.f_isFallingWithoutJumpAttempt := false
        this.f_isJumpAction := true
        this.f_isJumpOver := false
    }
    up_4(l_velocityProperties, l_acceleration, l_jumpBehavior, l_accelerationMultiplier) {
        if ((!this.f_isJumpOver)) {
            if ((this.f_gravityActionIndex < this.f_maxGravityActionIndex)) {
                l_acceleration2 := JR.i32(JR.i32(-(l_acceleration.getForward_0())) * l_accelerationMultiplier)
                l_velocityProperties.getVelocityYBasicDecimalP_0().addint_1(l_acceleration2)
                l_velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
                this.f_gravityActionIndex++
            } else {
            }
        } else {
        }
        if (this.f_isJumpAction) {
            l_jumpBehavior.process_0()
            this.f_isJumpAction := false
        }
    }
    inputFrames_1(l_velocityProperties) {
        if (((this.f_gravityActionIndex > 0) && (l_velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0))) {
            this.f_isJumpOver := true
        }
    }
}


