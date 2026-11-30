; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class ColorCompositeSpriteIndexedAnimationFactory extends BaseImageAnimationFactory {
    static jinterfaces := " ProceduralAnimationInterfaceFactoryInterface "
    f_animationFactorySpriteScaleUtil := JNull
    f_basicColorArray := JNull

    initFields_ColorCompositeSpriteIndexedAnimationFactory() {
        this.f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil.getInstance_0()
    }
    jinit_ColorCompositeSpriteIndexedAnimationFactory_5(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_ColorCompositeSpriteIndexedAnimationFactory()
        this.f_basicColorArray := l_basicColorArray
        return this
    }
    getInstance_1(l_instanceId) {
        l_sprite := this.f_animationFactorySpriteScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        return SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(l_sprite, this.getImage_0(), this.f_basicColorArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    getInstanceAnimation_1(l_animationInterface) {
        return this.getInstance_1(0)
    }
}


