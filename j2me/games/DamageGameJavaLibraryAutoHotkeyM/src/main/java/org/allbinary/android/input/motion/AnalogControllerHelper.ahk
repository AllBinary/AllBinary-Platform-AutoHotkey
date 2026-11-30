; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class AnalogControllerHelper extends JObject {
    f_reduceTimeFactor := 0
    f_SCALE_VALUE := 0
    f_rightTimeElapsedHelper := JNull
    f_leftTimeElapsedHelper := JNull
    f_downTimeElapsedHelper := JNull
    f_upTimeElapsedHelper := JNull

    initFields_AnalogControllerHelper() {
        this.f_SCALE_VALUE := AnalogControllerConfigurationFactory.getInstance_0().f_SCALE_VALUE
        this.f_rightTimeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_leftTimeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_downTimeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_upTimeElapsedHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
    }
    jinit_AnalogControllerHelper_1(l_reduceTimeFactor) {
        this.jinit_JObject_0()
        this.initFields_AnalogControllerHelper()
        this.f_reduceTimeFactor := l_reduceTimeFactor
        return this
    }
    right_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) {
        this.f_rightTimeElapsedHelper.f_delay := (((JR.i32(this.f_SCALE_VALUE - l_xAnalogValue)) >> ((this.f_reduceTimeFactor) & 31)))
        if (this.f_rightTimeElapsedHelper.isTimeTNT_0()) {
            l_collidableDestroyableDamageableLayer.right_0()
        }
    }
    left_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) {
        this.f_leftTimeElapsedHelper.f_delay := (((JR.i32(this.f_SCALE_VALUE + l_xAnalogValue)) >> ((this.f_reduceTimeFactor) & 31)))
        if (this.f_leftTimeElapsedHelper.isTimeTNT_0()) {
            l_collidableDestroyableDamageableLayer.left_0()
        }
    }
    up_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) {
        this.f_upTimeElapsedHelper.f_delay := (((JR.i32(this.f_SCALE_VALUE - l_xAnalogValue)) >> ((this.f_reduceTimeFactor) & 31)))
        if (this.f_upTimeElapsedHelper.isTimeTNT_0()) {
            l_collidableDestroyableDamageableLayer.up_0()
        }
    }
    down_2(l_collidableDestroyableDamageableLayer, l_xAnalogValue) {
        this.f_downTimeElapsedHelper.f_delay := (((JR.i32(this.f_SCALE_VALUE + l_xAnalogValue)) >> ((this.f_reduceTimeFactor) & 31)))
        if (this.f_downTimeElapsedHelper.isTimeTNT_0()) {
            l_collidableDestroyableDamageableLayer.down_0()
        }
    }
}


