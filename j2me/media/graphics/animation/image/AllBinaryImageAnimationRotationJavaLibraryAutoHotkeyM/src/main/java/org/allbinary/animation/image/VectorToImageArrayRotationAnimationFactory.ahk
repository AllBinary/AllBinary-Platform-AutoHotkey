; Generated Code Do Not Modify
; package org.allbinary.animation.image

class VectorToImageArrayRotationAnimationFactory extends BaseImageAnimationFactory {
    f_imageArray := JNull
    f_angleIncrement := 0

    initFields_VectorToImageArrayRotationAnimationFactory() {
        this.f_imageArray := NullImage.f_NULL_IMAGE_ARRAY
    }
    jinit_VectorToImageArrayRotationAnimationFactory_3(l_vectorInfo, l_basicColor, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(AnimationFrameToImageUtil.getInstance_0().getInstanceTranslate_3(l_vectorInfo.getWidth_0(), l_vectorInfo.getHeight_0(), VectorAnimation.createVectorAnimation_3(l_vectorInfo.getPoints_0(), l_basicColor, l_animationBehaviorFactory.getOrCreateInstance_0())), PrimitiveIntUtil.getArrayInstance_0(), 0, 0, 0, 0, l_animationBehaviorFactory)
        this.initFields_VectorToImageArrayRotationAnimationFactory()
        this.init_0()
        return this
    }
    init_0() {
        l_angleFactory := AngleFactory.getInstance_0()
        this.f_angleIncrement := JR.idiv(l_angleFactory.f_TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0())
        this.f_imageArray := ImageToRotationImageArrayUtil.getInstance_0().generate_3(this.getImage_0(), this.getAngleIncrement_0(), l_angleFactory.f_TOTAL_ANGLE)
    }
    getInstance_1(l_instanceId) {
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            return AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(this.f_imageArray, AngleInfo.getInstance_1(JR.i16(this.getAngleIncrement_0())), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return AdjustedImageArrayRotationAnimation.createAnimation_4(this.f_imageArray, AngleInfo.getInstance_1(JR.i16(this.f_angleIncrement)), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getAngleIncrement_0() {
        return this.f_angleIncrement
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


