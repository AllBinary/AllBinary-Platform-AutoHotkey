; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageModifierUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_resourceCallbackStrings := JNull
    f_playnUtil := JNull
    f_alphaArray := JNull

    initFields_ImageModifierUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_resourceCallbackStrings := ResourceCallbackStrings.getInstance_0()
        this.f_playnUtil := HTMLPlaynUtil.getInstance_0()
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
    }
    changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
    }
    setAlpha_4(l_originalImage, l_image, l_imageIndex, l_alpha) {
        l_alphaF := JR.f32(l_alpha)
        l_alphaFloat := JR.f32(JR.fdiv(l_alphaF, 255.0))
        this.setAlphaF_4(l_originalImage, l_image, l_imageIndex, l_alphaFloat)
    }
    setAlphaF_4(l_originalImage, l_image, l_imageIndex, l_alpha) {
        if (this.f_alphaArray[l_imageIndex + 1]) {
            this.f_alphaArray[l_imageIndex + 1] := false
            this.setAlpha2_4(l_originalImage, l_image, l_imageIndex, l_alpha)
        }
    }
    setAlpha2_4(l_originalImage, l_image, l_imageIndex, l_alpha) {
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage.getImage_0()
        l_originalPlaynImage := (l_originalImage).getImage_0()
        l_canvas := this.f_playnUtil.getCanvas_1(l_canvasImage)
        l_canvas.clear_0()
        l_canvas.setAlpha_1(l_alpha)
        l_canvas.draw_3(l_originalPlaynImage, 0, 0)
    }
    setAlpha3_2(l_image, l_alpha) {
        l_alphaF := l_alpha
        l_alphaFloat := JR.f32(JR.fdiv(l_alphaF, 255.0))
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage.getImage_0()
        l_canvas := this.f_playnUtil.getCanvas_1(l_canvasImage)
        l_canvas.setAlpha_1(l_alphaFloat)
    }
    getImageArray_1(l_originalImageArray) {
        l_size := l_originalImageArray.Length
        this.f_alphaArray := JR.newArray(l_size, false)
        l_imageArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN79883 := true
        while ((jforN79883 ? (jforN79883 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageArray[l_index + 1] := l_originalImageArray[l_index + 1]
            this.handleImage_3(l_imageArray, l_index, l_originalImageArray[l_index + 1])
        }
        return l_imageArray
    }
    handleImage_3(l_imageArray, l_index, l_image) {
        l_image3 := (l_image).getImage_0()
        if ((l_image3 != JNull)) {
            if (((l_image3.isReady_0() || ((l_image3.width_0() + l_image3.height_0()) <= 0)) || (JR.eq(l_image.getName_0(), this.f_resourceCallbackStrings.f_FROM_DATA)))) {
                this.copy_4(l_imageArray, l_index, l_image, l_image3)
            } else {
                l_callback := ImageModifierUtil_ImageCopyCallback().jinit_ImageModifierUtil_ImageCopyCallback_5(this, l_imageArray, l_index, l_image, l_image3)
                l_image3.addCallback_1(l_callback)
            }
        } else {
            this.f_logUtil.putF_3((this.f_resourceCallbackStrings.f_NULL . JR.boolString(l_image.isMutable_0())), this, this.f_resourceCallbackStrings.f_HANDLE_IMAGE)
        }
    }
    copy_4(l_imageArray, l_index, l_image, l_image3) {
        try {
            l_image2 := Image.createImageWH_2(JR.d2i(l_image3.width_0()), JR.d2i(l_image3.height_0()))
            l_graphics := l_image2.getGraphics_0()
            l_graphics.drawImage_4(l_image, 0, 0, Anchor.f_TOP_LEFT)
            l_imageArray[l_index + 1] := l_image2
        } catch Any as jcaughtN81853e {
            jcaughtN81853 := JR.caught(jcaughtN81853e)
            if (JR.instanceOf(jcaughtN81853, "Exception")) {
                l_e := jcaughtN81853
            this.f_logUtil.putF_3((this.f_commonStrings.f_EXCEPTION_LABEL . this.f_resourceCallbackStrings.f_DONE), this, this.f_resourceCallbackStrings.f_HANDLE_IMAGE)
            } else {
                throw jcaughtN81853
            }
        }
    }
    reset_0() {
        l_size := this.f_alphaArray.Length
        l_index := 0
        jforN82402 := true
        while ((jforN82402 ? (jforN82402 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_alphaArray[l_index + 1] := true
        }
    }
}

class ImageModifierUtil_ImageCopyCallback extends JObject {
    static jinterfaces := " Callback "
    f_imageModifierUtil := JNull
    f_imageArray := JNull
    f_index := 0
    f_image := JNull
    f_image3 := JNull

    initFields_ImageModifierUtil_ImageCopyCallback() {
    }
        jinit_ImageModifierUtil_ImageCopyCallback_5(l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3) {
            this.jinit_JObject_0()
            this.initFields_ImageModifierUtil_ImageCopyCallback()
            this.f_imageModifierUtil := l_imageModifierUtil
            this.f_imageArray := l_imageArray
            this.f_index := l_index
            this.f_image := l_image
            this.f_image3 := l_image3
            return this
        }
        onSuccess_1(l_resource) {
            l_logUtil := LogUtil.getInstance_0()
            l_resourceCallbackStrings := this.f_imageModifierUtil.f_resourceCallbackStrings
            l_logUtil.putF_3((l_resourceCallbackStrings.f_DONE . this.f_image.getName_0()), this, l_resourceCallbackStrings.f_HANDLE_IMAGE)
            this.f_imageModifierUtil.copy_4(this.f_imageArray, this.f_index, this.f_image, this.f_image3)
        }
        onFailure_1(l_e) {
            l_logUtil := LogUtil.getInstance_0()
            l_resourceCallbackStrings := this.f_imageModifierUtil.f_resourceCallbackStrings
            l_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1(this.f_imageModifierUtil.f_commonStrings.f_EXCEPTION_LABEL).append_1(l_resourceCallbackStrings.f_ERROR).append_1(this.f_image.getName_0()).toString_0(), this, l_resourceCallbackStrings.f_HANDLE_IMAGE, l_e)
        }
}


