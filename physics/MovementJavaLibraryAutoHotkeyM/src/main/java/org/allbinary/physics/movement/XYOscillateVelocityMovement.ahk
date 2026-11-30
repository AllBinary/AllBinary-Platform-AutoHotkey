; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class XYOscillateVelocityMovement extends BasicConstantVelocityMovement {
    f_oscillateMin := 0
    f_oscillateMax := 0
    f_oscillate := 0
    f_oscillatePositive := false

    initFields_XYOscillateVelocityMovement() {
    }
    jinit_XYOscillateVelocityMovement_3(l_speedBasicDecimal, l_oscillateMin, l_oscillateMax) {
        this.jinit_BasicConstantVelocityMovement_2(l_speedBasicDecimal, VelocityProperties().jinit_VelocityProperties_2(JR.i32(l_speedBasicDecimal.getUnscaled_0()), JR.i32(l_speedBasicDecimal.getUnscaled_0())))
        this.initFields_XYOscillateVelocityMovement()
        this.f_oscillateMin := l_oscillateMin
        this.f_oscillateMax := l_oscillateMax
        return this
    }
    process_1(l_layer) {
        super.process_1(l_layer)
        if ((this.f_oscillate < this.f_oscillateMin)) {
            this.f_oscillatePositive := true
            this.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addint_1(3000)
        } else if ((this.f_oscillate > this.f_oscillateMax)) {
            this.f_oscillatePositive := false
            this.getVelocityProperties_0().getVelocityYBasicDecimalP_0().subtractint_1(3000)
        }
        if (this.f_oscillatePositive) {
            this.f_oscillate++
            this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addint_1(5000)
        } else {
            this.f_oscillate--
            this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().subtractint_1(5000)
        }
    }
}


