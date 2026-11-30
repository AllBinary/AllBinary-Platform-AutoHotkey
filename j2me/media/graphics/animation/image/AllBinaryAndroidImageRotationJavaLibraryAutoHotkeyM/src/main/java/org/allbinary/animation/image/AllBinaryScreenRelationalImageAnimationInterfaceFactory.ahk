; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryScreenRelationalImageAnimationInterfaceFactory extends BaseImageAnimationFactory {
    f_lastImage := JNull

    initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory() {
        this.f_lastImage := NullImage.f_NULL_IMAGE
    }
    jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2(l_image, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), 0, 0, 0, 0, l_animationBehaviorFactory)
        this.initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
        if ((!JR.eq(this.f_lastImage, NullImage.f_NULL_IMAGE))) {
            l_androidImageInterface := this.f_lastImage
            l_androidImageInterface.getBitmap_0().recycle_0()
        }
        l_scale := ScreenRelationalUtil.getInstance_0().getScaleImage_1(l_image)
        this.f_lastImage := ImageScaleUtil.getInstance_0().createImage_5(GameFeatureImageCacheFactory.getInstance_0(), this.getImage_0(), l_scale, l_scale, false)
        return this
    }
    getInstance_1(l_instanceId) {
        return ImageAnimation().jinit_ImageAnimation_2(this.f_lastImage, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


