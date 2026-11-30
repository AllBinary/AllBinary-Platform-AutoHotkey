; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageModifierUtil extends JObject {
    f_imageUtil := JNull
    f_colorArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageModifierUtil")
            return
        ImageModifierUtil.f_instance := ImageModifierUtil().jinit_ImageModifierUtil_0()
    }

    initFields_ImageModifierUtil() {
        this.f_imageUtil := ImageUtil.getInstance_0()
        this.f_colorArray := JR.newArray(1, 0)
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
        l_newBufferedImage := this.f_imageUtil.getBufferedImage_1(l_image)
        l_r := l_basicColor.f_red
        l_g := l_basicColor.f_green
        l_b := l_basicColor.f_blue
        l_width := l_image.getWidth_0()
        l_height := l_image.getHeight_0()
        l_colorModel := JNull
        l_dataElements := JNull
        l_ax := 0
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_index := 0
        jforN72288 := true
        while ((jforN72288 ? (jforN72288 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
            l_index2 := 0
            jforN72296 := true
            while ((jforN72296 ? (jforN72296 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                l_colorModel := l_newBufferedImage.getColorModel_0()
                l_dataElements := l_newBufferedImage.getRaster_0().getDataElements_3(l_index, l_index2, JNull)
                l_ax := l_colorModel.getAlpha_1(l_dataElements)
                l_rx := l_colorModel.getRed_1(l_dataElements)
                l_gx := l_colorModel.getGreen_1(l_dataElements)
                l_bx := l_colorModel.getBlue_1(l_dataElements)
                if ((((l_rx != 0) || (l_gx != 0)) || (l_bx != 0))) {
                    l_newBufferedImage.setRGB_3(l_index, l_index2, ((((JR.i32(l_ax << ((24) & 31))) | (JR.i32(l_r << ((16) & 31)))) | (JR.i32(l_g << ((8) & 31)))) | (l_b)))
                }
            }
        }
    }
    changeColor_4(l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor) {
        l_newBufferedImage := this.f_imageUtil.getBufferedImage_1(l_image)
        l_MAX := 255.0
        l_r := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_red)), l_MAX))
        l_g := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_green)), l_MAX))
        l_b := JR.f32(JR.fdiv((JR.f32(l_basicColor.f_blue)), l_MAX))
        l_width := l_image.getWidth_0()
        l_height := l_image.getHeight_0()
        l_colorModel := JNull
        l_dataElements := JNull
        l_ax := 0
        l_rx := 0
        l_gx := 0
        l_bx := 0
        l_index := 0
        jforN73583 := true
        while ((jforN73583 ? (jforN73583 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
            l_index2 := 0
            jforN73591 := true
            while ((jforN73591 ? (jforN73591 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                l_colorModel := l_newBufferedImage.getColorModel_0()
                l_dataElements := l_newBufferedImage.getRaster_0().getDataElements_3(l_index, l_index2, JNull)
                l_ax := l_colorModel.getAlpha_1(l_dataElements)
                l_rx := l_colorModel.getRed_1(l_dataElements)
                l_gx := l_colorModel.getGreen_1(l_dataElements)
                l_bx := l_colorModel.getBlue_1(l_dataElements)
                l_rx := JR.d2i(JR.f32(l_rx * l_r))
                l_gx := JR.d2i(JR.f32(l_gx * l_g))
                l_bx := JR.d2i(JR.f32(l_bx * l_b))
                l_newBufferedImage.setRGB_3(l_index, l_index2, ((((JR.i32(l_ax << ((24) & 31))) | (JR.i32(l_rx << ((16) & 31)))) | (JR.i32(l_gx << ((8) & 31)))) | (l_bx)))
            }
        }
    }
    setAlpha_4(l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt) {
        l_alpha := JR.i8(l_alphaInt)
        l_newBufferedImage := this.f_imageUtil.getBufferedImage_1(l_image)
        l_width := l_image.getWidth_0()
        l_height := l_image.getHeight_0()
        l_raster := l_newBufferedImage.getAlphaRaster_0()
        l_index := 0
        jforN74581 := true
        while ((jforN74581 ? (jforN74581 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
            l_index2 := 0
            jforN74589 := true
            while ((jforN74589 ? (jforN74589 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                l_raster.getPixel_3(l_index, l_index2, this.f_colorArray)
                this.f_colorArray[1] := (l_alpha & this.f_colorArray[1])
                l_raster.setPixel_3(l_index, l_index2, this.f_colorArray)
            }
        }
    }
    getImageArray_1(l_originalImageArray) {
        try {
            l_newImageArray := JR.newArray(l_originalImageArray.Length, JNull)
            l_size := l_newImageArray.Length
            l_originalImage := JNull
            l_index := 0
            jforN75165 := true
            while ((jforN75165 ? (jforN75165 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_originalImage := l_originalImageArray[l_index + 1]
                l_image := ImageCreationUtil.getInstance_0().createImageWH_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
                l_image.getGraphics_0().drawImage_4(l_originalImage, 0, 0, Anchor.f_TOP_LEFT)
                l_newImageArray[l_index + 1] := l_image
            }
            return l_newImageArray
        } catch Any as jcaughtN75010e {
            jcaughtN75010 := JR.caught(jcaughtN75010e)
            if (JR.instanceOf(jcaughtN75010, "Exception")) {
                l_e := jcaughtN75010
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "getImageArray", l_e)
            return l_originalImageArray
            } else {
                throw jcaughtN75010
            }
        }
    }
    handleImage_3(l_imageArray, l_index, l_image) {
    }
    reset_0() {
    }
}


