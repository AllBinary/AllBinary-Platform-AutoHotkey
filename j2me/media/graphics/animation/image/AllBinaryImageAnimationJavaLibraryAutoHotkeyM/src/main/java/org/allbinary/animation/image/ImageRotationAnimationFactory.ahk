; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageRotationAnimationFactory extends BaseImageAnimationFactory {
    f_angleIncrement := 0

    initFields_ImageRotationAnimationFactory() {
    }
    jinit_ImageRotationAnimationFactory_7(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_ImageRotationAnimationFactory()
        this.f_angleIncrement := l_angleIncrement
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
        return this
    }
    getInstance_1(l_instanceId) {
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AdjustedImageBaseRotationAnimation().jinit_AdjustedImageBaseRotationAnimation_6(this.getImage_0(), AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return ImageBaseRotationAnimation().jinit_ImageBaseRotationAnimation_4(this.getImage_0(), AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getAngleIncrementP_0() {
        return this.f_angleIncrement
    }
}


