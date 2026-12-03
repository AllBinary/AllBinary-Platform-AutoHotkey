; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageModifierUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_resourceCallbackStrings := JNull
    f_alphaArray := JNull

    initFields_ImageModifierUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_resourceCallbackStrings := ResourceCallbackStrings.getInstance_0()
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
        l_canvas := l_canvasImage.canvas_0()
        l_canvas.clear_0()
        l_canvas.setAlpha_1(l_alpha)
        l_canvas.drawImage_3(l_originalPlaynImage, 0, 0)
    }
    setAlpha3_2(l_image, l_alpha) {
        l_alphaF := l_alpha
        l_alphaFloat := JR.f32(JR.fdiv(l_alphaF, 255.0))
        l_htmlImage := l_image
        l_canvasImage := l_htmlImage.getImage_0()
        l_canvas := l_canvasImage.canvas_0()
        l_canvas.setAlpha_1(l_alphaFloat)
    }
    getImageArray_1(l_originalImageArray) {
        l_size := l_originalImageArray.Length
        this.f_alphaArray := JR.newArray(l_size, false)
        l_imageArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN79754 := true
        while ((jforN79754 ? (jforN79754 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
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
                l_callback := ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1().jinit_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1_5(l_image, l_imageArray, l_index, l_image3, this)
                l_image3.addCallback_1(l_callback)
            }
        } else {
            this.f_logUtil.putF_3((this.f_resourceCallbackStrings.f_NULL . JR.boolString(l_image.isMutable_0())), this, this.f_resourceCallbackStrings.f_HANDLE_IMAGE)
        }
    }
    copy_4(l_imageArray, l_index, l_image, l_image3) {
        try {
            l_image2 := Image.createImageWH_2(l_image3.width_0(), l_image3.height_0())
            l_graphics := l_image2.getGraphics_0()
            l_graphics.drawImage_4(l_image, 0, 0, Anchor.f_TOP_LEFT)
            l_imageArray[l_index + 1] := l_image2
        } catch Any as jcaughtN80625e {
            jcaughtN80625 := JR.caught(jcaughtN80625e)
            if (JR.instanceOf(jcaughtN80625, "Exception")) {
                l_e := jcaughtN80625
            this.f_logUtil.putF_3((this.f_commonStrings.f_EXCEPTION_LABEL . this.f_resourceCallbackStrings.f_DONE), this, this.f_resourceCallbackStrings.f_HANDLE_IMAGE)
            } else {
                throw jcaughtN80625
            }
        }
    }
    reset_0() {
        l_size := this.f_alphaArray.Length
        l_index := 0
        jforN81174 := true
        while ((jforN81174 ? (jforN81174 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_alphaArray[l_index + 1] := true
        }
    }
}

class ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1 extends Callback {
    f_image := JNull
    f_imageArray := JNull
    f_index := 0
    f_image3 := JNull
    f_jouter := JNull

    initFields_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1() {
    }
        jinit_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1_5(l_image, l_imageArray, l_index, l_image3, l_jouter) {
            this.jinit_Callback_0()
            this.initFields_ImageModifierUtil_ImageModifierUtil_Anon_handleImage_1()
            this.f_image := l_image
            this.f_imageArray := l_imageArray
            this.f_index := l_index
            this.f_image3 := l_image3
            this.f_jouter := l_jouter
            return this
        }
        onSuccess_1(l_resource) {
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.putF_3((this.f_jouter.f_resourceCallbackStrings.f_DONE . this.f_image.getName_0()), this, this.f_jouter.f_resourceCallbackStrings.f_HANDLE_IMAGE)
            this.f_jouter.copy_4(this.f_imageArray, this.f_index, this.f_image, this.f_image3)
        }
        onFailure_1(l_e) {
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_jouter.f_commonStrings.f_EXCEPTION_LABEL).append_1(this.f_jouter.f_resourceCallbackStrings.f_ERROR).append_1(this.f_image.getName_0()).toString_0(), this, this.f_jouter.f_resourceCallbackStrings.f_HANDLE_IMAGE)
        }
}


