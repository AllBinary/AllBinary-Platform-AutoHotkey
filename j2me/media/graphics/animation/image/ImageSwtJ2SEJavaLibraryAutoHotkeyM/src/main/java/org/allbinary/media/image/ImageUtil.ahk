; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageUtil extends JObject {
    f_logUtil := JNull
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
        this.f_logUtil := LogUtil.getInstance_0()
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
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        } catch Any as jcaughtN90553e {
            jcaughtN90553 := JR.caught(jcaughtN90553e)
            if (JR.instanceOf(jcaughtN90553, "Exception")) {
                l_e := jcaughtN90553
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN90553
            }
        }
        return this
    }
    create_2(l_width, l_height) {
        l_display := BareMain.f_shell.getDisplay_0()
        return Image().jinit_Image_3(l_display, l_width, l_height)
    }
    createBufferedImage_3(l_bufferedImageArray, l_percent, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_bufferedImage := JNull
        l_imageData := JNull
        l_index := 0
        jforN91101 := true
        while ((jforN91101 ? (jforN91101 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_imageData := l_bufferedImage.getImageData_0()
            l_newWidth := (JR.idiv(JR.i32(l_imageData.f_width * l_percent), 100))
            l_newHeight := (JR.idiv(JR.i32(l_imageData.f_height * l_percent), 100))
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImage2_3(l_bufferedImageArray, l_percent, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_bufferedImage := JNull
        l_imageData := JNull
        l_index := 0
        jforN91777 := true
        while ((jforN91777 ? (jforN91777 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_bufferedImage := l_bufferedImageArray[l_index + 1]
            l_imageData := l_bufferedImage.getImageData_0()
            l_newWidth := JR.d2i((JR.f32(JR.f32(l_imageData.f_width) * l_percent)))
            l_newHeight := JR.d2i((JR.f32(JR.f32(l_imageData.f_height) * l_percent)))
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImage3_4(l_bufferedImageArray, l_width, l_height, l_scale) {
        l_size := l_bufferedImageArray.Length
        l_scaledBufferedImageArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN92381 := true
        while ((jforN92381 ? (jforN92381 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_scaledBufferedImageArray[l_index + 1] := this.createBufferedImage5_4(l_bufferedImageArray[l_index + 1], l_width, l_height, l_scale)
        }
        return l_scaledBufferedImageArray
    }
    createBufferedImage4_3(l_bufferedImage, l_newWidth, l_newHeight) {
        return this.createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, true)
    }
    createBufferedImage5_4(l_bufferedImage, l_newWidth, l_newHeight, l_scale) {
        return this.createBufferedImage6_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, false)
    }
    createBufferedImage6_5(l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate) {
        l_imageData := l_bufferedImage.getImageData_0()
        l_width := JR.f32(l_imageData.f_width)
        l_height := JR.f32(l_imageData.f_height)
        l_d_newWidth := JR.f32(l_newWidth)
        l_d_newHeight := JR.f32(l_newHeight)
        l_widthRatio := JR.f32(JR.fdiv(l_d_newWidth, l_width))
        l_heightRatio := JR.f32(JR.fdiv(l_d_newHeight, l_height))
        l_ratioX := JR.f32(1.0)
        l_ratioY := JR.f32(1.0)
        if (l_scale) {
            l_ratioX := l_widthRatio
            l_ratioY := l_heightRatio
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().appendfloat_1(l_width).append_1(this.f_commonSeps.f_FORWARD_SLASH).appendfloat_1(l_height).append_1(this.f_commonSeps.f_COLON).appendint_1(l_newWidth).append_1(this.f_commonSeps.f_FORWARD_SLASH).appendint_1(l_newHeight).append_1(this.f_commonSeps.f_COLON).appendfloat_1(l_widthRatio).append_1(this.f_commonSeps.f_FORWARD_SLASH).appendfloat_1(l_heightRatio).toString_0(), this, this.f_CREATE_BUFFERED_IMAGE)
        l_dx := 0.0
        l_dy := 0.0
        if (((!l_scale) && l_allowTranslate)) {
            l_dx := JR.f32(JR.fdiv((JR.f32(JR.f32(l_newWidth) - l_width)), 2.0))
            l_dy := JR.f32(JR.fdiv((JR.f32(JR.f32(l_newHeight) - l_height)), 2.0))
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Translate dx: ").appendfloat_1(l_dx).append_1(" dy: ").appendfloat_1(l_dy).toString_0(), this, this.f_CREATE_BUFFERED_IMAGE)
        }
        l_newBufferedImage := Image().jinit_Image_3(BareMain.f_shell.getDisplay_0(), l_newWidth, l_newHeight)
        l_gc := GC().jinit_GC_1(l_newBufferedImage)
        l_affineTransform := Transform().jinit_Transform_1(l_gc.getDevice_0())
        l_affineTransform.scale_2(l_ratioX, l_ratioY)
        l_affineTransform.translate_2(l_dx, l_dy)
        l_gc.setTransform_1(l_affineTransform)
        l_gc.setAntialias_1(SWT.f_ON)
        l_gc.setInterpolation_1(SWT.f_HIGH)
        l_gc.drawImage_9(l_bufferedImage, 0, 0, l_bufferedImage.getBounds_0().f_width, l_bufferedImage.getBounds_0().f_height, 0, 0, l_newWidth, l_newHeight)
        l_gc.dispose_0()
        return l_newBufferedImage
    }
    drawTransformedImage_6(l_image, l_parent, l_dx, l_dy, l_width, l_height) {
        l_imageCanvas := Canvas().jinit_Canvas_2(l_parent, SWT.f_NONE_4)
        l_imageCanvas.addPaintListener_1(ImageUtil_ImageUtil_Anon_drawTransformedImage_1().jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5(l_dx, l_dy, l_image, l_width, l_height))
        return l_imageCanvas
    }
    toString_1(l_bufferedImage) {
        l_commonLabels := CommonLabels.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_imageData := l_bufferedImage.getImageData_0()
        l_stringBuffer.append_1(" org.eclipse.swt.graphics.Image: ")
        l_stringBuffer.append_1(l_commonLabels.f_WIDTH_LABEL)
        l_stringBuffer.appendint_1(l_imageData.f_width)
        l_stringBuffer.append_1(l_commonLabels.f_HEIGHT_LABEL)
        l_stringBuffer.appendint_1(l_imageData.f_height)
        l_stringBuffer.append_1(" Type: ")
        l_stringBuffer.appendint_1(l_imageData.f_type)
        return l_stringBuffer.toString_0()
    }
}

class ImageUtil_ImageUtil_Anon_drawTransformedImage_1 extends PaintListener {
    f_dx := 0
    f_dy := 0
    f_image := JNull
    f_width := 0
    f_height := 0

    initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
    }
        jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5(l_dx, l_dy, l_image, l_width, l_height) {
            this.jinit_PaintListener_0()
            this.initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1()
            this.f_dx := l_dx
            this.f_dy := l_dy
            this.f_image := l_image
            this.f_width := l_width
            this.f_height := l_height
            return this
        }
        paintControl_1(l_event) {
            l_gc := l_event.f_gc
            l_affineTransform := Transform().jinit_Transform_1(l_gc.getDevice_0())
            l_affineTransform.translate_2(this.f_dx, this.f_dy)
            l_gc.setAntialias_1(SWT.f_ON)
            l_gc.setInterpolation_1(SWT.f_HIGH)
            l_gc.drawImage_9(this.f_image, 0, 0, this.f_image.getBounds_0().f_width, this.f_image.getBounds_0().f_height, 0, 0, this.f_width, this.f_height)
        }
}


