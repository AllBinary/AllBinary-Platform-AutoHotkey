; Generated Code Do Not Modify
; package org.allbinary.physics.movement

class DelayedConstantVelocityMovement extends BasicConstantVelocityMovement {
    f_timeDelayHelper := JNull

    initFields_DelayedConstantVelocityMovement() {
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(60)
    }
    jinit_DelayedConstantVelocityMovement_2(l_basicDecimal, l_velocityProperties) {
        this.jinit_BasicConstantVelocityMovement_2(l_basicDecimal, l_velocityProperties)
        this.initFields_DelayedConstantVelocityMovement()
        return this
    }
    init_3(l_speedBasicDecimal, l_angle, l_otherAngle) {
    }
    process_1(l_layer) {
        if (this.f_timeDelayHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            super.process_1(l_layer)
        }
    }
}


