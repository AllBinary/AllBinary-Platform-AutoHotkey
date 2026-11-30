; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageJ2MEScaleUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageJ2MEScaleUtil")
            return
        ImageJ2MEScaleUtil.f_instance := ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil_0()
    }

    initFields_ImageJ2MEScaleUtil() {
    }
    static getInstance_0() {
        return ImageJ2MEScaleUtil.f_instance
    }
    jinit_ImageJ2MEScaleUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageJ2MEScaleUtil()
        return this
    }
    scaleArray_3(l_images, l_width, l_height) {
        l_index := 0
        jforN71840 := true
        while ((jforN71840 ? (jforN71840 := false, true) : (l_index++, true)) && ((l_index < l_images.Length))) {
            l_image := l_images[l_index + 1]
            l_images[l_index + 1] := ImageScaleUtil.getInstance_0().createImage2_7(GameFeatureImageCacheFactory.getInstance_0(), l_image, JR.f32(JR.fdiv(JR.f32(l_width), 2.0)), JR.f32(l_image.getWidth_0()), JR.f32(l_height), JR.f32(l_image.getHeight_0()), false)
        }
        return l_images
    }
    scale_3(l_image, l_width, l_height) {
        return ImageScaleUtil.getInstance_0().createImage2_7(GameFeatureImageCacheFactory.getInstance_0(), l_image, JR.f32(l_width), JR.f32(l_image.getWidth_0()), JR.f32(l_height), JR.f32(l_image.getHeight_0()), false)
    }
}


