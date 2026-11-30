; Generated Code Do Not Modify
; package org.allbinary.animation.image

class LazyImageRotationAnimation extends RotationAnimation {
    f_logUtil := JNull
    f_layoutIndex := 0
    f_instanceId := 0
    f_animationInterfaceFactoryInterface := JNull
    f_NULL_INDEX_ANIMATION := JNull
    f_animation := JNull
    f_scaleProperties := JNull
    static f_SET_REAL_ANIMATION := "setRealAnimation"

    initFields_LazyImageRotationAnimation() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_scaleProperties := ScaleProperties.f_instance
    }
    jinit_LazyImageRotationAnimation_5(l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior) {
        this.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().f_QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), l_animationBehavior)
        this.initFields_LazyImageRotationAnimation()
        this.f_layoutIndex := l_layoutIndex
        this.f_instanceId := l_instanceId
        this.f_animationInterfaceFactoryInterface := l_animationInterfaceFactoryInterface
        l_imageCache := ImageCacheFactory.getInstance_0()
        l_imageCache.add_1(this)
        this.f_scaleProperties := l_scaleProperties
        this.f_NULL_INDEX_ANIMATION := NullRotationAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        
        this.f_animation := LazyImageRotationAnimation_ActualRotationAnimation().jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(this)
        return this
    }
    setRealAnimation_0() {
        try {
            l_animation := this.f_animation
            this.f_animationInterfaceFactoryInterface.setInitialScale_1(this.f_scaleProperties)
            this.f_animation := this.f_animationInterfaceFactoryInterface.getInstance_1(this.f_instanceId)
            this.f_animation.setState_1(l_animation)
        } catch Any as jcaughtN77120e {
            jcaughtN77120 := JR.caught(jcaughtN77120e)
            if (JR.instanceOf(jcaughtN77120, "Exception")) {
                l_e := jcaughtN77120
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, LazyImageRotationAnimation.f_SET_REAL_ANIMATION, l_e)
            } else {
                throw jcaughtN77120
            }
        }
    }
    setScale_2(l_scaleX, l_scaleY) {
        this.f_animation.setScale_2(l_scaleX, l_scaleY)
    }
    getAnimationBehavior_0() {
        return this.f_animation.getAnimationBehavior_0()
    }
    set_1(l_gl) {
        this.f_animation.set_1(l_gl)
    }
    setAlpha_1(l_alpha) {
        this.f_animation.setAlpha_1(l_alpha)
    }
    setDx_1(l_dx) {
        this.f_animation.setDx_1(l_dx)
    }
    setDy_1(l_dy) {
        this.f_animation.setDy_1(l_dy)
    }
    setMaxScale_2(l_maxScaleX, l_maxScaleY) {
        this.f_animation.setMaxScale_2(l_maxScaleX, l_maxScaleY)
    }
    nextRotation_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.nextRotation_0()
    }
    previousRotation_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.previousRotation_0()
    }
    nextRotationX_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.nextRotationX_0()
    }
    previousRotationX_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.previousRotationX_0()
    }
    nextRotationZ_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.nextRotationZ_0()
    }
    previousRotationZ_0() {
        l_rotationAnimation := (this.f_animation)
        l_rotationAnimation.previousRotationZ_0()
    }
    changeBasicColor_1(l_basicColor) {
        this.f_animation.changeBasicColor_1(l_basicColor)
    }
    getBasicColorP_0() {
        return this.f_animation.getBasicColorP_0()
    }
    getChangeBasicColor_0() {
        return this.f_animation.getChangeBasicColor_0()
    }
    getChangeColor_0() {
        return this.f_animation.getChangeColor_0()
    }
    getColor_0() {
        return this.f_animation.getColor_0()
    }
    getDx_0() {
        return this.f_animation.getDx_0()
    }
    getDy_0() {
        return this.f_animation.getDy_0()
    }
    isThreed_0() {
        return this.f_animation.isThreed_0()
    }
    nextFrame_0() {
        this.f_animation.nextFrame_0()
    }
    reset_0() {
        this.f_animation.reset_0()
    }
    setFrame_1(l_index) {
        this.f_animation.setFrame_1(l_index)
    }
    getFrame_0() {
        return this.f_animation.getFrame_0()
    }
    getAnimationSize_0() {
        return this.f_animation.getAnimationSize_0()
    }
    getSize_0() {
        return this.f_animation.getSize_0()
    }
    previousFrame_0() {
        this.f_animation.previousFrame_0()
    }
    isLastFrame_0() {
        return this.f_animation.isLastFrame_0()
    }
    setSequence_1(l_sequence) {
        this.f_animation.setSequence_1(l_sequence)
    }
    getSequence_0() {
        return this.f_animation.getSequence_0()
    }
    getWidth_0() {
        return this.f_animation.getWidth_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        try {
            this.f_animation.paintXY_3(l_graphics, l_x, l_y)
        } catch Any as jcaughtN80152e {
            jcaughtN80152 := JR.caught(jcaughtN80152e)
            if (JR.instanceOf(jcaughtN80152, "Exception")) {
                l_e := jcaughtN80152
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN80152
            }
        }
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        try {
            this.f_animation.paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
        } catch Any as jcaughtN80423e {
            jcaughtN80423 := JR.caught(jcaughtN80423e)
            if (JR.instanceOf(jcaughtN80423, "Exception")) {
                l_e := jcaughtN80423
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN80423
            }
        }
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_image := this.f_animationInterfaceFactoryInterface.getImage_0()
        return StringMaker().jinit_StringMaker_0().append_1(super.toString_0()).append_1(l_commonSeps.f_SPACE).append_1(l_image.getName_0()).append_1(l_commonSeps.f_SPACE).appendint_1(JR.d2i(l_image.getWidth_0())).append_1(l_commonSeps.f_SPACE).appendint_1(l_image.getHeight_0()).toString_0()
    }
}

class LazyImageRotationAnimation_ActualRotationAnimation extends RotationAnimation {
    f_lazyImageRotationAnimation := JNull
    f_index := 0

    initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
    }
            jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(l_lazyImageRotationAnimation) {
                this.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().f_QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), this.f_animationBehavior)
                this.initFields_LazyImageRotationAnimation_ActualRotationAnimation()
                this.f_lazyImageRotationAnimation := l_lazyImageRotationAnimation
                return this
            }
            setFrame_1(l_index) {
                this.f_index := l_index
            }
            getFrame_0() {
                return this.f_index
            }
            paintXY_3(l_graphics, l_x, l_y) {
                try {
                    ImageCacheFactory.getInstance_0().insertFirst_1(this.jouter)
                    this.f_lazyImageRotationAnimation.f_animation := this.f_lazyImageRotationAnimation.f_NULL_INDEX_ANIMATION
                } catch Any as jcaughtN76169e {
                    jcaughtN76169 := JR.caught(jcaughtN76169e)
                    if (JR.instanceOf(jcaughtN76169, "Exception")) {
                        l_e := jcaughtN76169
                    l_logUtil := LogUtil.getInstance_0()
                    l_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
                    } else {
                        throw jcaughtN76169
                    }
                }
            }
            paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
                try {
                    ImageCacheFactory.getInstance_0().insertFirst_1(this.jouter)
                    this.f_lazyImageRotationAnimation.f_animation := this.f_lazyImageRotationAnimation.f_NULL_INDEX_ANIMATION
                } catch Any as jcaughtN76523e {
                    jcaughtN76523 := JR.caught(jcaughtN76523e)
                    if (JR.instanceOf(jcaughtN76523, "Exception")) {
                        l_e := jcaughtN76523
                    l_logUtil := LogUtil.getInstance_0()
                    l_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
                    } else {
                        throw jcaughtN76523
                    }
                }
            }
}


