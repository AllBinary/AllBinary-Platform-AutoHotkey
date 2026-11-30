; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageUtil extends JObject {
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_IIOIMAGE_POOL_NAME := JNull
    f_CREATE_BUFFERED_IMAGE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageUtil")
            return
        ImageUtil.f_instance := ImageUtil().jinit_ImageUtil_0()
    }

    initFields_ImageUtil() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_IIOIMAGE_POOL_NAME := "IIOIMAGE_POOL_NAME"
        this.f_CREATE_BUFFERED_IMAGE := "createBufferedImage"
    }
    static getInstance_0() {
        return ImageUtil.f_instance
    }
    jinit_ImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageUtil()
        return this
    }
    getDefaultConfiguration_0() {
        l_ge := GraphicsEnvironment.getLocalGraphicsEnvironment_0()
        l_gd := l_ge.getDefaultScreenDevice_0()
        return l_gd.getDefaultConfiguration_0()
    }
    create_2(l_width, l_height) {
        l_graphicsConfiguration := this.getDefaultConfiguration_0()
        return l_graphicsConfiguration.createCompatibleImage_3(l_width, l_height, Transparency.f_TRANSLUCENT)
    }
    createBufferedImageForResize_3(l_bufferedImageArray, l_percent, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_bufferedImage := JNull
        l_index := 0
        jforN72247 := true
        while ((jforN72247 ? (jforN72247 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_newWidth := (JR.idiv(JR.i32(l_bufferedImage.getWidth_0() * l_percent), 100))
            l_newHeight := (JR.idiv(JR.i32(l_bufferedImage.getHeight_0() * l_percent), 100))
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_bufferedImage := JNull
        l_index := 0
        jforN72863 := true
        while ((jforN72863 ? (jforN72863 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_newWidth := JR.d2i((JR.f32(JR.f32(l_bufferedImage.getWidth_0()) * l_percent)))
            l_newHeight := JR.d2i((JR.f32(JR.f32(l_bufferedImage.getHeight_0()) * l_percent)))
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN73434 := true
        while ((jforN73434 ? (jforN73434 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage_4(l_bufferedImageArray[l_index + 1], l_width, l_height, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImageForSave_3(l_bufferedImage, l_newWidth, l_newHeight) {
        return this.createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, true)
    }
    createBufferedImage_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale) {
        return this.createBufferedImageAllowTranslate_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, false)
    }
    createBufferedImageAllowTranslate_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate) {
        l_width := Float(l_bufferedImage.getWidth_0())
        l_height := Float(l_bufferedImage.getHeight_0())
        l_d_newWidth := Float(l_newWidth)
        l_d_newHeight := Float(l_newHeight)
        l_widthRatio := JR.fdiv(l_d_newWidth, l_width)
        l_heightRatio := JR.fdiv(l_d_newHeight, l_height)
        l_ratioX := 1.0
        l_ratioY := 1.0
        if (l_scale) {
            l_ratioX := l_widthRatio
            l_ratioY := l_heightRatio
        }
        l_affineTransform := AffineTransform.getScaleInstance_2(l_ratioX, l_ratioY)
        if (((!l_scale) && l_allowTranslate)) {
            l_dx := JR.fdiv(((Float(l_newWidth) - l_width)), 2.0)
            l_dy := JR.fdiv(((Float(l_newHeight) - l_height)), 2.0)
            l_affineTransform.translate_2(l_dx, l_dy)
        }
        l_newBufferedImage := BufferedImage().jinit_BufferedImage_3(l_newWidth, l_newHeight, BufferedImage.f_TYPE_INT_ARGB_PRE)
        l_graphics := l_newBufferedImage.createGraphics_0()
        l_graphics.drawRenderedImage_2(l_bufferedImage, l_affineTransform)
        return l_newBufferedImage
    }
    createBufferedImageWithLargerCanvas_3(l_bufferedImage, l_newWidth, l_newHeight) {
        l_width := Float(l_bufferedImage.getWidth_0())
        l_height := Float(l_bufferedImage.getHeight_0())
        l_d_newWidth := Float(l_newWidth)
        l_d_newHeight := Float(l_newHeight)
        l_widthRatio := JR.fdiv(l_d_newWidth, l_width)
        l_heightRatio := JR.fdiv(l_d_newHeight, l_height)
        l_dx2 := JR.d2i(((Float(l_newWidth) - l_width)))
        l_dy2 := JR.d2i(((Float(l_newHeight) - l_height)))
        l_dx := JR.idiv(l_dx2, 2)
        l_dy := JR.idiv(l_dy2, 2)
        l_dx4 := JR.idiv(l_dx2, 4)
        l_dy4 := JR.idiv(l_dy2, 4)
        l_newBufferedImage := BufferedImage().jinit_BufferedImage_3(l_newWidth, l_newHeight, BufferedImage.f_TYPE_INT_ARGB_PRE)
        l_graphics := l_newBufferedImage.createGraphics_0()
        l_graphics.drawImage_4(l_bufferedImage, l_dx4, l_dy4, JNull)
        return l_newBufferedImage
    }
    convertToBufferedImage_1(l_toolkitImage) {
        if ((l_toolkitImage == JNull)) {
            return JNull
        }
        l_bufferedImage := BufferedImage().jinit_BufferedImage_3(l_toolkitImage.getWidth_1(JNull), l_toolkitImage.getHeight_1(JNull), BufferedImage.f_TYPE_INT_ARGB)
        l_g2d := l_bufferedImage.createGraphics_0()
        l_g2d.drawImage_4(l_toolkitImage, 0, 0, JNull)
        l_g2d.dispose_0()
        return l_bufferedImage
    }
    getBufferedImage_1(l_image) {
        l_bufferedImage := JNull
        if (l_image.isMutable_0()) {
            l_j2seImage := l_image
            l_bufferedImage := l_j2seImage.getImage_0()
        } else {
            l_j2seImage := l_image
            l_bufferedImage := l_j2seImage.getImage_0()
        }
        return l_bufferedImage
    }
    toString_1(l_bufferedImage) {
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(" BufferedImage -")
        l_stringBuffer.append_1(l_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(l_bufferedImage.getWidth_0())
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(l_bufferedImage.getHeight_0())
        l_stringBuffer.append_1(" Type: ")
        l_stringBuffer.appendint_1(l_bufferedImage.getType_0())
        return l_stringBuffer.toString_0()
    }
}


