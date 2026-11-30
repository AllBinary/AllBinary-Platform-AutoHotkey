; Generated Code Do Not Modify
; package org.allbinary.animation.image.sprite

class ImageCaptionIndexedAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_animationFactoryImageScaleUtil := JNull
    f_animationFactorySpriteScaleUtil := JNull
    f_captionImage := JNull
    f_spriteMovieImage := JNull
    f_frameWidth := 0
    f_frameHeight := 0
    f_captionDx := 0
    f_captionDy := 0
    f_dx := 0
    f_dy := 0
    f_time := 0
    f_soundInterface := JNull
    f_scaleProperties := JNull
    f_animationBehaviorFactory := JNull

    initFields_ImageCaptionIndexedAnimationFactory() {
        this.f_animationFactoryImageScaleUtil := AnimationFactoryImageScaleUtil.getInstance_0()
        this.f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil.getInstance_0()
        this.f_scaleProperties := ScaleProperties.f_instance
    }
    jinit_ImageCaptionIndexedAnimationFactory_11(l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_ImageCaptionIndexedAnimationFactory()
        if ((JR.eq(l_animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()))) {
            ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        this.f_captionImage := l_captionImage
        this.f_spriteMovieImage := l_spriteMovieImage
        this.f_frameWidth := l_frameWidth
        this.f_frameHeight := l_frameHeight
        this.f_captionDx := l_captionDx
        this.f_captionDy := l_captionDy
        this.f_dx := l_dx
        this.f_dy := l_dy
        this.f_time := l_time
        this.f_soundInterface := l_soundInterface
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.f_captionImage, this.f_captionImage.getWidth_0(), this.f_captionImage.getHeight_0(), this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_animationInterface := ImageAnimation().jinit_ImageAnimation_2(l_scaledImage, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        l_sprite := this.f_animationFactorySpriteScaleUtil.createImage_5(this.f_spriteMovieImage, this.f_frameWidth, this.f_frameHeight, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_movieIndexedAnimationInterface := SpriteIndexedAnimation().jinit_SpriteIndexedAnimation_4(l_sprite, this.f_spriteMovieImage, BasicColorUtil.getInstance_0().f_ZERO_ARRAY, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        l_player := this.f_soundInterface.getPlayerP_0()
        if ((l_player == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Sound Was not Initialized"))
        }
        return CaptionIndexedAnimation().jinit_CaptionIndexedAnimation_9(l_animationInterface, l_movieIndexedAnimationInterface, l_player, this.f_captionDx, this.f_captionDy, this.f_dx, this.f_dy, this.f_time, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    setInitialScale_1(l_scaleProperties) {
        this.f_scaleProperties := l_scaleProperties
    }
}


