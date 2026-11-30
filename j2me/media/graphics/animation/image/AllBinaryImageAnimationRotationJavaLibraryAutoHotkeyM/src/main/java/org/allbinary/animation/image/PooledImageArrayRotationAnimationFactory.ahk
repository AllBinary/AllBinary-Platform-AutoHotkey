; Generated Code Do Not Modify
; package org.allbinary.animation.image

class PooledImageArrayRotationAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_allBinaryImageRotationAnimationInfo := JNull
    f_animationBehaviorFactory := JNull

    initFields_PooledImageArrayRotationAnimationFactory() {
        this.f_allBinaryImageRotationAnimationInfo := NullUtil.getInstance_0().f_NULL_OBJECT
    }
    static createFactory_2(l_image, l_animationBehaviorFactory) {
        l_totalAngle := AngleFactory.getInstance_0().f_TOTAL_ANGLE
        l_angleIncrement := (JR.idiv(l_totalAngle, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))
        return PooledImageArrayRotationAnimationFactory().jinit_PooledImageArrayRotationAnimationFactory_7(l_image, l_image.getWidth_0(), l_image.getHeight_0(), JR.i32(-(((l_image.getWidth_0() >> ((2) & 31))))), JR.i32(-(((l_image.getHeight_0() >> ((2) & 31))))), l_angleIncrement, l_animationBehaviorFactory)
    }
    static createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_totalAngle := AngleFactory.getInstance_0().f_TOTAL_ANGLE
        l_angleIncrement := (JR.idiv(l_totalAngle, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))
        return PooledImageArrayRotationAnimationFactory().jinit_PooledImageArrayRotationAnimationFactory_7(l_image, l_image.getWidth_0(), l_image.getHeight_0(), l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory)
    }
    jinit_PooledImageArrayRotationAnimationFactory_7(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_PooledImageArrayRotationAnimationFactory()
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        l_totalAngle := AngleFactory.getInstance_0().f_TOTAL_ANGLE
        l_imageArray := ImageToRotationImageArrayUtil.getInstance_0().generate_3(l_image, l_angleIncrement, l_totalAngle)
        this.f_allBinaryImageRotationAnimationInfo := ImageArrayRotationAnimationInfo().jinit_ImageArrayRotationAnimationInfo_5(l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy)
        return this
    }
    getInstance_1(l_instanceId) {
        return AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo_2(this.f_allBinaryImageRotationAnimationInfo, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


