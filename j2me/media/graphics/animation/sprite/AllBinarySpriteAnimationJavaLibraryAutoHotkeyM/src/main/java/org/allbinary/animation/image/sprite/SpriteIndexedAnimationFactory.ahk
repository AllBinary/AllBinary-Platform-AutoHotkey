; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class SpriteIndexedAnimationFactory extends BaseImageAnimationFactory {
    static jinterfaces := " ProceduralAnimationInterfaceFactoryInterface "
    f_animationFactorySpriteScaleUtil := JNull
    f_basicColorArray := JNull

    initFields_SpriteIndexedAnimationFactory() {
        this.f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil.getInstance_0()
        this.f_basicColorArray := BasicColorUtil.getInstance_0().f_ZERO_ARRAY
    }
    static createCWHDXY_7(l_image, l_basicColorArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        return SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(l_image, l_basicColorArray, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
    }
    static createCWH_5(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory) {
        l_spriteIndexedAnimationFactory := SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(l_image, l_basicColorArray, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        l_spriteIndexedAnimationFactory.initHWH_0()
        return l_spriteIndexedAnimationFactory
    }
    static createWH_4(l_image, l_width, l_height, l_animationBehaviorFactory) {
        return SpriteIndexedAnimationFactory().jinit_SpriteIndexedAnimationFactory_8(l_image, BasicColorUtil.getInstance_0().f_ZERO_ARRAY, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
    }
    jinit_SpriteIndexedAnimationFactory_8(l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_SpriteIndexedAnimationFactory()
        this.f_basicColorArray := l_basicColorArray
        return this
    }
    initHWH_0() {
        this.f_animationFactoryInitializationVisitor.f_dx := JR.i32(-(((this.f_animationFactoryInitializationVisitor.f_width >> ((2) & 31)))))
        this.f_animationFactoryInitializationVisitor.f_dy := JR.i32(-(((this.f_animationFactoryInitializationVisitor.f_height >> ((2) & 31)))))
        if (AndroidUtil.isAndroid_0()) {
            this.f_animationFactoryInitializationVisitor.f_dx := JR.i32(this.f_animationFactoryInitializationVisitor.f_dx + 3)
        }
    }
    getInstance_1(l_instanceId) {
        l_sprite := this.f_animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            return AdjustedSpriteIndexedAnimation().jinit_AdjustedSpriteIndexedAnimation_6(l_sprite, this.getImage_0(), this.f_basicColorArray, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(l_sprite, this.getImage_0(), this.f_basicColorArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getInstanceAnimation_1(l_animationInterface) {
        return this.getInstance_1(0)
    }
}


