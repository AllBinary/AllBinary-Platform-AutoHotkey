; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageModifierUtil extends JObject {
    f_paint := JNull

    initFields_ImageModifierUtil() {
        this.f_paint := Paint().jinit_Paint_1(Paint.f_ANTI_ALIAS_FLAG)
    }

    jinit_ImageModifierUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageModifierUtil()
        return this
    }
    static getInstanceOrCreate_0() {
        return ImageModifierUtil().jinit_ImageModifierUtil_0()
    }
    setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
        this.f_paint.setColorFilter_1(PorterDuffColorFilter().jinit_PorterDuffColorFilter_2(l_basicColor.intValue_0(), PorterDuff.f_Mode.f_SRC_IN))
    }
    changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
        this.f_paint.setColorFilter_1(PorterDuffColorFilter().jinit_PorterDuffColorFilter_2(l_basicColor.intValue_0(), PorterDuff.f_Mode.f_SRC_IN))
    }
    setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alphaInt) {
        if ((l_alphaInt != this.f_paint.getAlpha_0())) {
            this.f_paint.setAlpha_1(l_alphaInt)
        }
    }
    getImageArray_1(l_originalImageArray) {
        return l_originalImageArray
    }
    handleImage_3(l_imageArray, l_index, l_image) {
    }
    reset_0() {
    }
}


