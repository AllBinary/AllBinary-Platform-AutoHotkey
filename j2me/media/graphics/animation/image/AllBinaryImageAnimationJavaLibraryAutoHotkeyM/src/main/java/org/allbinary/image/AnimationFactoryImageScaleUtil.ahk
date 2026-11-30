; Generated Code Do Not Modify
; package org.allbinary.image

class AnimationFactoryImageScaleUtil extends JObject {
    f_imageScaleUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AnimationFactoryImageScaleUtil")
            return
        AnimationFactoryImageScaleUtil.f_instance := AnimationFactoryImageScaleUtil().jinit_AnimationFactoryImageScaleUtil_0()
    }

    initFields_AnimationFactoryImageScaleUtil() {
        this.f_imageScaleUtil := ImageJ2MEScaleUtil.getInstance_0()
    }

    jinit_AnimationFactoryImageScaleUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AnimationFactoryImageScaleUtil()
        return this
    }
    static getInstance_0() {
        return AnimationFactoryImageScaleUtil.f_instance
    }
    createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight) {
        l_scaledImage := JNull
        if (((l_scaleWidth != 0) && (l_scaleHeight != 0))) {
            l_scaleX := JR.f32(JR.fdiv((JR.f32(l_scaleWidth)), (JR.f32(l_width))))
            l_scaleY := JR.f32(JR.fdiv((JR.f32(l_scaleHeight)), (JR.f32(l_height))))
            if (((((l_scaleX == JR.f32(1.0)) && (l_scaleY == JR.f32(1.0)))) || (((l_scaleX == JR.f32(0.0)) || (l_scaleY == JR.f32(0.0)))))) {
                l_scaledImage := l_image
            } else {
                l_scaledWidth := JR.d2i((JR.f32(l_scaleX * JR.f32(l_width))))
                l_scaledHeight := JR.d2i((JR.f32(l_scaleY * JR.f32(l_height))))
                l_scaledImage := this.f_imageScaleUtil.scale_3(l_image, l_scaledWidth, l_scaledHeight)
            }
        } else {
            l_scaledImage := l_image
        }
        return l_scaledImage
    }
    processAdjust_1(l_baseImageAnimationFactory) {
        l_scaleProperties := l_baseImageAnimationFactory.getScalePropertiesP_0()
        if (((l_scaleProperties.f_scaleWidth != 0) && (l_scaleProperties.f_scaleHeight != 0))) {
            l_animationFactoryInitializationVisitor := l_baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP_0()
            l_scaleX := JR.f32(JR.fdiv((JR.f32(l_scaleProperties.f_scaleWidth)), (JR.f32(l_animationFactoryInitializationVisitor.f_width))))
            l_scaleY := JR.f32(JR.fdiv((JR.f32(l_scaleProperties.f_scaleHeight)), (JR.f32(l_animationFactoryInitializationVisitor.f_height))))
            if (((((l_scaleX == JR.f32(1.0)) && (l_scaleY == JR.f32(1.0)))) || (((l_scaleX == JR.f32(0.0)) || (l_scaleY == JR.f32(0.0)))))) {
            } else {
                l_animationFactoryInitializationVisitor.f_dx := JR.d2i((JR.f32(JR.f32(l_animationFactoryInitializationVisitor.f_originalDx) * l_scaleX)))
                l_animationFactoryInitializationVisitor.f_dy := JR.d2i((JR.f32(JR.f32(l_animationFactoryInitializationVisitor.f_originalDy) * l_scaleY)))
            }
        } else {
        }
    }
}


