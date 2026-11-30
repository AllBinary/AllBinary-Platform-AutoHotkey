; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryArrayImageRotationAnimationFactory extends BaseImageAnimationFactory {
    f_imageArray := JNull
    f_angleIncrement := 0

    initFields_AllBinaryArrayImageRotationAnimationFactory() {
        this.f_imageArray := NullImage.f_NULL_IMAGE_ARRAY
    }
    static createFactory_3(l_image, l_dx, l_dy) {
        l_arrayImageRotationAnimationFactory := AllBinaryArrayImageRotationAnimationFactory().jinit_AllBinaryArrayImageRotationAnimationFactory_5(l_image, l_image.getWidth_0(), l_image.getHeight_0(), JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()), AnimationBehaviorFactory.getInstance_0())
        l_arrayImageRotationAnimationFactory.initDXY_2(l_dx, l_dy)
        return l_arrayImageRotationAnimationFactory
    }
    static createFactoryA_4(l_image, l_dx, l_dy, l_angleIncrement) {
        l_arrayImageRotationAnimationFactory := AllBinaryArrayImageRotationAnimationFactory().jinit_AllBinaryArrayImageRotationAnimationFactory_5(l_image, l_image.getWidth_0(), l_image.getHeight_0(), l_angleIncrement, AnimationBehaviorFactory.getInstance_0())
        l_arrayImageRotationAnimationFactory.initDXY_2(l_dx, l_dy)
        return l_arrayImageRotationAnimationFactory
    }
    jinit_AllBinaryArrayImageRotationAnimationFactory_5(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_AllBinaryArrayImageRotationAnimationFactory()
        this.f_angleIncrement := l_angleIncrement
        this.init_0()
        return this
    }
    init_0() {
        this.setImageArray_1(ImageToRotationImageArrayUtil.getInstance_0().generate_3(this.getImage_0(), this.getAngleIncrement_0(), AngleFactory.getInstance_0().f_TOTAL_ANGLE))
    }
    initDXY_2(l_dx, l_dy) {
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
        this.f_animationFactoryInitializationVisitor.f_originalDx := l_dx
        this.f_animationFactoryInitializationVisitor.f_originalDy := l_dy
    }
    getInstance_1(l_instanceId) {
        l_scaledImageArray := JR.newArray(this.f_imageArray.Length, JNull)
        l_size := l_scaledImageArray.Length
        l_image := this.getImage_0()
        l_index := 0
        jforN74400 := true
        while ((jforN74400 ? (jforN74400 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_scaledImageArray[l_index + 1] := this.f_animationFactoryImageScaleUtil.createImage_5(l_image, l_image.getWidth_0(), l_image.getHeight_0(), this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        }
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(l_scaledImageArray, AngleInfo.getInstance_1(JR.i16(this.getAngleIncrement_0())), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return ImageArrayRotationAnimation().jinit_ImageArrayRotationAnimation_4(l_scaledImageArray, AngleInfo.getInstance_1(JR.i16(this.getAngleIncrement_0())), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    setImageArray_1(l_imageArray) {
        this.f_imageArray := l_imageArray
    }
    getAngleIncrement_0() {
        return this.f_angleIncrement
    }
}


