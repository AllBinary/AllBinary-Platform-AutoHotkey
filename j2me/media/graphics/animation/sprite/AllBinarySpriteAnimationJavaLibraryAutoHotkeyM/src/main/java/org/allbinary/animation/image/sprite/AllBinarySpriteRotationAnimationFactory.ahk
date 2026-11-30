; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class AllBinarySpriteRotationAnimationFactory extends BaseImageAnimationFactory {
    static jinterfaces := " ProceduralAnimationInterfaceFactoryInterface "
    f_animationFactorySpriteScaleUtil := JNull

    initFields_AllBinarySpriteRotationAnimationFactory() {
        this.f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil.getInstance_0()
    }
    static createWHDY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), ((l_image.getHeight_0() >> ((2) & 31))), ((l_image.getHeight_0() >> ((2) & 31))), 0, 0, l_animationBehaviorFactory)
        l_spriteRotationAnimationFactory.initWH_2(l_dx, l_dy)
        return l_spriteRotationAnimationFactory
    }
    static createWH_2(l_image, l_animationBehaviorFactory) {
        return AllBinarySpriteRotationAnimationFactory.createWHDY_4(l_image, 0, 0, l_animationBehaviorFactory)
    }
    static createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getHeight_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
        l_spriteRotationAnimationFactory.init_2(l_dx, l_dy)
        return l_spriteRotationAnimationFactory
    }
    static createDXYQ_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), ((l_image.getHeight_0() >> ((2) & 31))), ((l_image.getHeight_0() >> ((2) & 31))), 0, 0, l_animationBehaviorFactory)
        l_spriteRotationAnimationFactory.init_2(l_dx, l_dy)
        return l_spriteRotationAnimationFactory
    }
    static createQ_2(l_image, l_animationBehaviorFactory) {
        return AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), ((l_image.getHeight_0() >> ((2) & 31))), ((l_image.getHeight_0() >> ((2) & 31))), 0, 0, l_animationBehaviorFactory)
    }
    static createWHF_2(l_image, l_animationBehaviorFactory) {
        return AllBinarySpriteRotationAnimationFactory().jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getHeight_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
    }
    jinit_AllBinarySpriteRotationAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_AllBinarySpriteRotationAnimationFactory()
        if ((JR.eq(l_animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()))) {
            ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        return this
    }
    init_2(l_dx, l_dy) {
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
    }
    initWH_2(l_dx, l_dy) {
        this.init_2(l_dx, l_dy)
        this.f_animationFactoryInitializationVisitor.f_dx := JR.i32(this.f_animationFactoryInitializationVisitor.f_dx + JR.idiv(JR.i32(-(this.f_animationFactoryInitializationVisitor.f_width)), 5))
        this.f_animationFactoryInitializationVisitor.f_dy := JR.i32(this.f_animationFactoryInitializationVisitor.f_dy + JR.idiv(JR.i32(-(this.f_animationFactoryInitializationVisitor.f_height)), 5))
    }
    getInstance_1(l_instanceId) {
        l_sprite := this.f_animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            return AllBinaryAdjustedSpriteRotationAnimation().jinit_AllBinaryAdjustedSpriteRotationAnimation_5(l_sprite, this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return AllBinarySpriteRotationAnimation().jinit_AllBinarySpriteRotationAnimation_3(l_sprite, this.getImage_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getInstanceAnimation_1(l_animationInterface) {
        return this.getInstance_1(0)
    }
}


