; Generated Code Do Not Modify
; package org.allbinary.animation.caption

class CaptionAnimationHelper extends CaptionAnimationHelperBase {
    f_timeHelper := JNull
    f_textAnimation := JNull
    f_captionAnimation := JNull
    f_animation := JNull

    initFields_CaptionAnimationHelper() {
        this.f_timeHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(620)
        this.f_textAnimation := TextAnimation().jinit_TextAnimation_2(StringUtil.getInstance_0().f_EMPTY_STRING, AnimationBehavior.getInstance_0())
        this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    jinit_CaptionAnimationHelper_5(l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy) {
        this.jinit_CaptionAnimationHelperBase_0()
        this.initFields_CaptionAnimationHelper()
        this.f_captionAnimation := CaptionAnimation().jinit_CaptionAnimation_6(l_captionAnimation, this.f_textAnimation, l_captionDx, l_captionDy, l_dx, l_dy)
        return this
    }
    isShowing_0() {
        if ((JR.eq(this.f_animation, this.f_captionAnimation))) {
            return true
        } else {
            return false
        }
    }
    tick_0() {
        if (this.f_timeHelper.isTime_1(GameTickTimeDelayHelperFactory.getInstance_0().f_startTime)) {
            this.f_animation := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        }
    }
    update_2(l_message, l_basicColor) {
        this.f_textAnimation.setBasicColorP_1(l_basicColor)
        this.f_textAnimation.setText_1(l_message)
        this.f_animation := this.f_captionAnimation
        this.f_timeHelper.setStartTimeTNT_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_animation.paintXY_3(l_graphics, l_x, l_y)
    }
}


