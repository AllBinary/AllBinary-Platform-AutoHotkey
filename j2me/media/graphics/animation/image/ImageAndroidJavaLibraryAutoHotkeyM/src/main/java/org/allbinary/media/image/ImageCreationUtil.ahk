; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageCreationUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCreationUtil")
            return
        ImageCreationUtil.f_instance := ImageCreationUtil().jinit_ImageCreationUtil_0()
    }

    initFields_ImageCreationUtil() {
    }
    static getInstance_0() {
        return ImageCreationUtil.f_instance
    }
    jinit_ImageCreationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCreationUtil()
        return this
    }
    createImageWH_2(l_width, l_height) {
        l_image := GameFeatureImageCacheFactory.getInstance_0().get_3(JR.getClass(this).getName_0(), l_width, l_height)
        return l_image
    }
    createImage_4(l_width, l_height, l_maxScaleX, l_maxScaleY) {
        l_image := GameFeatureImageCacheFactory.getInstance_0().get_3(JR.getClass(this).getName_0(), JR.i32(JR.d2i((JR.f32(JR.f32(l_width) * l_maxScaleX))) + 1), JR.i32(JR.d2i((JR.f32(JR.f32(l_height) * l_maxScaleY))) + 1))
        return l_image
    }
}


