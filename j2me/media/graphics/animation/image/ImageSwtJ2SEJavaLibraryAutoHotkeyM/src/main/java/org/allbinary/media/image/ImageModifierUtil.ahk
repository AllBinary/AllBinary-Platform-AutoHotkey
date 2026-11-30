; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageModifierUtil extends JObject {
    f_logUtil := JNull
    f_imageCopyUtil := JNull
    f_features := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageModifierUtil")
            return
        ImageModifierUtil.f_instance := ImageModifierUtil().jinit_ImageModifierUtil_0()
    }

    initFields_ImageModifierUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_imageCopyUtil := ImageCopyUtil.getInstance_0()
        this.f_features := Features.getInstance_0()
    }

    jinit_ImageModifierUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageModifierUtil()
        return this
    }
    static getInstanceOrCreate_0() {
        return ImageModifierUtil.f_instance
    }
    setBasicColorP_1(l_basicColor) {
    }
    setColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
        l_newBufferedImage := JNull
        if (l_image.isMutable_0()) {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        } else {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        }
        l_r := l_basicColor.f_red
        l_g := l_basicColor.f_green
        l_b := l_basicColor.f_blue
        l_width := l_image.getWidth_0()
        l_height := l_image.getHeight_0()
        l_imageData := l_newBufferedImage.getImageData_0()
        if ((l_imageData.f_depth == 24)) {
            l_rx := 0
            l_gx := 0
            l_bx := 0
            l_index3 := 0
            l_index := 0
            jforN74805 := true
            while ((jforN74805 ? (jforN74805 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
                l_index2 := 0
                jforN74813 := true
                while ((jforN74813 ? (jforN74813 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                    l_index3 := JR.i32((JR.i32(l_index2 * l_imageData.f_bytesPerLine)) + (JR.i32(l_index * 4)))
                    l_rx := JR.i32(((l_imageData.f_data[l_index3 + 1] & 0xFF)) << ((16) & 31))
                    l_gx := JR.i32(((l_imageData.f_data[JR.i32(l_index3 + 1) + 1] & 0xFF)) << ((8) & 31))
                    l_bx := ((l_imageData.f_data[JR.i32(l_index3 + 2) + 1] & 0xFF))
                    if ((((l_rx != 0) || (l_gx != 0)) || (l_bx != 0))) {
                        l_imageData.f_data[l_index3 + 1] := JR.i8(l_r)
                        l_imageData.f_data[JR.i32(l_index3 + 1) + 1] := JR.i8(l_g)
                        l_imageData.f_data[JR.i32(l_index3 + 2) + 1] := JR.i8(l_b)
                    }
                }
            }
        }
    }
    changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
        if (this.f_features.isFeature_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            if ((l_image.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_image)
                l_openGLESImage.f_imageProcessor := ModifierOpenGLESImageProcessor.getInstance_0()
                l_openGLESImage.f_openGLESImageProperties.f_redf := l_basicColor.getRedComponent_0()
                l_openGLESImage.f_openGLESImageProperties.f_greenf := l_basicColor.getGreenComponent_0()
                l_openGLESImage.f_openGLESImageProperties.f_bluef := l_basicColor.getBlueComponent_0()
                return
            }
        }
        l_newBufferedImage := JNull
        if (l_image.isMutable_0()) {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        } else {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        }
        l_MAX := 255.0
        l_r := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_red)), l_MAX))
        l_g := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_green)), l_MAX))
        l_b := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_blue)), l_MAX))
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_imageData := l_newBufferedImage.getImageData_0()
        if ((l_imageData.f_depth == 24)) {
            l_size := l_imageData.f_data.Length
            l_index := 0
            jforN76801 := true
            while ((jforN76801 ? (jforN76801 := false, true) : (l_index := JR.i32(l_index + 4), true)) && ((l_index < l_size))) {
                l_rx := JR.i32(((l_imageData.f_data[l_index + 1] & 0xFF)) << ((16) & 31))
                l_gx := JR.i32(((l_imageData.f_data[JR.i32(l_index + 1) + 1] & 0xFF)) << ((8) & 31))
                l_bx := ((l_imageData.f_data[JR.i32(l_index + 2) + 1] & 0xFF))
                l_rx := JR.d2i(JR.f32(l_rx * l_r))
                l_gx := JR.d2i(JR.f32(l_gx * l_g))
                l_bx := JR.d2i(JR.f32(l_bx * l_b))
                l_imageData.f_data[l_index + 1] := JR.i8(l_rx)
                l_imageData.f_data[JR.i32(l_index + 1) + 1] := JR.i8(l_gx)
                l_imageData.f_data[JR.i32(l_index + 2) + 1] := JR.i8(l_bx)
            }
        }
    }
    setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt) {
        if (this.f_features.isFeature_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            if ((l_image.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_image)
                l_openGLESImage.f_imageProcessor := ModifierOpenGLESImageProcessor.getInstance_0()
                l_openGLESImage.f_openGLESImageProperties.f_alphaf := JR.f32(JR.fdiv((JR.f32(l_alphaInt)), JR.f32(255.0)))
                return
            }
        }
        this.setAlphaSWT_2(l_image, l_alphaInt)
    }
    setAlphaSWT_2(l_image, l_alphaInt) {
        l_alpha := JR.i8(l_alphaInt)
        l_newBufferedImage := JNull
        if (l_image.isMutable_0()) {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        } else {
            l_swtImage := l_image
            l_newBufferedImage := l_swtImage.getImage_0()
        }
        l_newBufferedImage.getImageData_0().f_alpha := l_alpha
    }
    getImageArray_1(l_originalImageArray) {
        try {
            l_newImageArray := JR.newArray(l_originalImageArray.Length, JNull)
            l_size := l_newImageArray.Length
            l_originalImage := JNull
            l_index := 0
            jforN78567 := true
            while ((jforN78567 ? (jforN78567 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_originalImage := l_originalImageArray[l_index + 1]
                l_image := this.f_imageCopyUtil.createImage_1(l_originalImage)
                l_newImageArray[l_index + 1] := l_image
            }
            return l_newImageArray
        } catch Any as jcaughtN78412e {
            jcaughtN78412 := JR.caught(jcaughtN78412e)
            if (JR.instanceOf(jcaughtN78412, "Exception")) {
                l_e := jcaughtN78412
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "getImageArray", l_e)
            return l_originalImageArray
            } else {
                throw jcaughtN78412
            }
        }
    }
    handleImage_3(l_imageArray, l_index, l_image) {
    }
    reset_0() {
    }
}


