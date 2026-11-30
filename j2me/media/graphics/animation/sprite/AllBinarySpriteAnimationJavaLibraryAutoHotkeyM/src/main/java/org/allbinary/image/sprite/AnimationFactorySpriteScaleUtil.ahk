; Generated Code Do Not Modify
; package org.allbinary.image.sprite

class AnimationFactorySpriteScaleUtil extends JObject {
    f_imageCache := JNull
    f_imageScaleUtil := JNull
    f_openGLUtil := JNull
    f_j2seMath := JNull
    f_openGLESImageExclusionUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationFactorySpriteScaleUtil")
            return
        AnimationFactorySpriteScaleUtil.f_instance := AnimationFactorySpriteScaleUtil().jinit_AnimationFactorySpriteScaleUtil_0()
    }

    initFields_AnimationFactorySpriteScaleUtil() {
        this.f_imageCache := ImageCacheFactory.getInstance_0()
        this.f_imageScaleUtil := ImageScaleUtil.getInstance_0()
        this.f_openGLUtil := OpenGLUtil.getInstance_0()
        this.f_j2seMath := J2SEMath.getInstance_0()
        this.f_openGLESImageExclusionUtil := OpenGLESImageExclusionUtil.getInstance_0()
    }

    jinit_AnimationFactorySpriteScaleUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationFactorySpriteScaleUtil()
        return this
    }
    static getInstance_0() {
        return AnimationFactorySpriteScaleUtil.f_instance
    }
    createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight) {
        l_spriteFactory := SpriteFactory.getInstance_0()
        l_sprite := JNull
        l_scaledImage := JNull
        if (((l_scaleWidth != 0) && (l_scaleHeight != 0))) {
            l_scaleX := JR.f32(JR.fdiv((JR.f32(l_scaleWidth)), (JR.f32(l_width))))
            l_scaleY := JR.f32(JR.fdiv((JR.f32(l_scaleHeight)), (JR.f32(l_height))))
            if (((((l_scaleX == JR.f32(1.0)) && (l_scaleY == JR.f32(1.0)))) || (((l_scaleX == JR.f32(0.0)) || (l_scaleY == JR.f32(0.0)))))) {
                l_scaledImage := this.f_openGLUtil.addImage_1(l_image)
                l_sprite := l_spriteFactory.createSprite_3(l_scaledImage, l_width, l_height)
            } else {
                if (this.f_openGLESImageExclusionUtil.isCustomScaling_1(l_image)) {
                    l_width2 := this.f_j2seMath.round_1(JR.f32(JR.f32((l_scaleWidth)) - JR.f32(0.5)))
                    l_height2 := this.f_j2seMath.round_1(JR.f32(JR.f32((l_scaleHeight)) - JR.f32(0.5)))
                    l_multiplesOf16Width := JR.idiv(l_width2, 16)
                    l_by16Width := JR.i32(l_multiplesOf16Width * 16)
                    l_scaleX := JR.f32(JR.fdiv((JR.f32(l_by16Width)), JR.f32(l_width)))
                    l_multiplesOf16Height := JR.idiv(l_height2, 16)
                    l_by16Height := JR.i32(l_multiplesOf16Height * 16)
                    l_scaleY := JR.f32(JR.fdiv((JR.f32(l_by16Height)), JR.f32(l_height)))
                    if ((l_scaleWidth < l_width)) {
                        l_scaleX := JR.f32(l_scaleX * JR.f32(2.35))
                    }
                    if ((l_scaleHeight < l_height)) {
                        l_scaleY := JR.f32(l_scaleY * JR.f32(2.35))
                    }
                }
                l_scaledImage := this.f_imageScaleUtil.createImage2_7(this.f_imageCache, l_image, l_scaleX, JR.f32(1.0), l_scaleY, JR.f32(1.0), true)
                l_sprite := l_spriteFactory.createSprite_3(l_scaledImage, JR.d2i((JR.f32(JR.f32(l_width) * l_scaleX))), JR.d2i((JR.f32(JR.f32(l_height) * l_scaleY))))
            }
        } else {
            l_scaledImage := this.f_openGLUtil.addImage_1(l_image)
            l_sprite := l_spriteFactory.createSprite_3(l_scaledImage, l_width, l_height)
        }
        return l_sprite
    }
}


