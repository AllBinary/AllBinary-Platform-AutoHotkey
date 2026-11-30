; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayRotationAnimationPool extends BasicArrayListResetablePool {
    static f_IMAGE_ROTATION_ANIMATION_POOL := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageArrayRotationAnimationPool")
            return
        ImageArrayRotationAnimationPool.f_IMAGE_ROTATION_ANIMATION_POOL := ImageArrayRotationAnimationPool().jinit_ImageArrayRotationAnimationPool_1(ImageArrayRotationAnimationCacheableInterfaceFactory().jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0())
    }

    initFields_ImageArrayRotationAnimationPool() {
    }
    jinit_ImageArrayRotationAnimationPool_1(l_cacheableInterfaceFactoryInterface) {
        this.jinit_BasicArrayListResetablePool_1(l_cacheableInterfaceFactoryInterface)
        this.initFields_ImageArrayRotationAnimationPool()
        return this
    }
    static getInstance_0() {
        return ImageArrayRotationAnimationPool.f_IMAGE_ROTATION_ANIMATION_POOL
    }
    remove_1(l_key) {
        l_cacheableInterface := super.remove_1(l_key)
        l_allBinaryImageRotationAnimationInfo := l_key
        l_imageArrayRotationAnimationCacheable := (l_cacheableInterface)
        l_imageArrayRotationAnimationCacheable.setImageArray_1(l_allBinaryImageRotationAnimationInfo.getImageArray_0())
        return l_cacheableInterface
    }
}


