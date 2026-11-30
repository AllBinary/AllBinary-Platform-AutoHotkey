; Generated Code Do Not Modify
; package org.allbinary.game.physics.velocity

class DragVelocityBehavior extends VelocityBehaviorBase {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DragVelocityBehavior")
            return
        DragVelocityBehavior.f_instance := DragVelocityBehavior().jinit_DragVelocityBehavior_0()
    }

    initFields_DragVelocityBehavior() {
    }

    jinit_DragVelocityBehavior_0() {
        this.jinit_VelocityBehaviorBase_0()
        this.initFields_DragVelocityBehavior()
        return this
    }
    reduce_3(l_velocityProperties, l_nominator, l_denominator) {
        if ((l_velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0() != 0)) {
            l_basicDecimal := l_velocityProperties.getVelocityXBasicDecimalP_0()
            l_basicDecimal.multiplyint_1(l_nominator)
            l_basicDecimal.divideint_1(l_denominator)
        }
        if ((l_velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            l_basicDecimal := l_velocityProperties.getVelocityYBasicDecimalP_0()
            l_basicDecimal.multiplyint_1(l_nominator)
            l_basicDecimal.divideint_1(l_denominator)
        }
    }
    reduceX_3(l_velocityProperties, l_nominator, l_denominator) {
        l_basicDecimal := l_velocityProperties.getVelocityXBasicDecimalP_0()
        if ((l_basicDecimal.getUnscaled_0() != 0)) {
            l_basicDecimal.multiplyint_1(l_nominator)
            l_basicDecimal.divideint_1(l_denominator)
        }
    }
    reduceY_3(l_velocityProperties, l_nominator, l_denominator) {
        if ((l_velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            l_basicDecimal := l_velocityProperties.getVelocityYBasicDecimalP_0()
            l_basicDecimal.multiplyint_1(l_nominator)
            l_basicDecimal.divideint_1(l_denominator)
        }
    }
}


