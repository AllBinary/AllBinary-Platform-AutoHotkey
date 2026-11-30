; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class OneRowSpriteIndexedAnimationFactory extends BaseImageAnimationFactory {
    f_animationFactorySpriteScaleUtil := JNull

    initFields_OneRowSpriteIndexedAnimationFactory() {
        this.f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil.getInstance_0()
    }
    static createFactoryDX_3(l_image, l_dx, l_animationBehaviorFactory) {
        l_oneRowSpriteIndexedAnimationFactory := OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getHeight_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
        l_oneRowSpriteIndexedAnimationFactory.initW_1(l_dx)
        return l_oneRowSpriteIndexedAnimationFactory
    }
    static createFactoryDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_oneRowSpriteIndexedAnimationFactory := OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getHeight_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
        l_oneRowSpriteIndexedAnimationFactory.init_2(l_dx, l_dy)
        return l_oneRowSpriteIndexedAnimationFactory
    }
    static createFactoryWH_4(l_image, l_width, l_height, l_animationBehaviorFactory) {
        return OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
    }
    static createFactory_2(l_image, l_animationBehaviorFactory) {
        return OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getHeight_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
    }
    jinit_OneRowSpriteIndexedAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_OneRowSpriteIndexedAnimationFactory()
        return this
    }
    init_2(l_dx, l_dy) {
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
    }
    initW_1(l_dx) {
        this.init_2(l_dx, 0)
        this.f_animationFactoryInitializationVisitor.f_dx := JR.i32(this.f_animationFactoryInitializationVisitor.f_dx + JR.i32(-(((this.f_animationFactoryInitializationVisitor.f_width >> ((2) & 31))))))
    }
    getInstance_1(l_instanceId) {
        l_sprite := this.f_animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            return AdjustedSpriteIndexedAnimation().jinit_AdjustedSpriteIndexedAnimation_6(l_sprite, this.getImage_0(), BasicColorUtil.getInstance_0().f_ZERO_ARRAY, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(l_sprite, this.getImage_0(), BasicColorUtil.getInstance_0().f_ZERO_ARRAY, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
}


