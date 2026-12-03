; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageCopyUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_gameFeatureFactory := JNull
    f_features := JNull
    f_openGLFeatureFactory := JNull
    f_openGLUtil := JNull
    f_openGLESImageExclusionUtil := JNull
    f_NO_COPY := JNull
    f_UNABLE := JNull
    f_INFORMATION := JNull
    f_LEADERBOARD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCopyUtil")
            return
        ImageCopyUtil.f_instance := ImageCopyUtil().jinit_ImageCopyUtil_0()
    }

    initFields_ImageCopyUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        this.f_features := Features.getInstance_0()
        this.f_openGLFeatureFactory := OpenGLFeatureFactory.getInstance_0()
        this.f_openGLUtil := OpenGLUtil.getInstance_0()
        this.f_openGLESImageExclusionUtil := OpenGLESImageExclusionUtil.getInstance_0()
        this.f_NO_COPY := "SWT should not copy images after initial loading as the alpha is not honored"
        this.f_UNABLE := "Unable to scale image without dimensions"
        this.f_INFORMATION := "about_"
        this.f_LEADERBOARD := "leaderboard"
    }
    static getInstance_0() {
        return ImageCopyUtil.f_instance
    }
    jinit_ImageCopyUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCopyUtil()
        return this
    }
    createImageForRotation_1(l_originalImage) {
        if (this.f_features.isFeature_1(this.f_openGLFeatureFactory.f_OPENGL)) {
            l_image := l_originalImage
            l_image := SwtOpenGLESImageBridge.addImage_2(this.f_openGLUtil, l_image)
            return l_image
        } else {
            return this.createImage_1(l_originalImage)
        }
    }
    createImage_1(l_originalImage) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_originalImage
        }
        l_originalImage2 := l_originalImage
        if (this.f_features.isFeature_1(this.f_openGLFeatureFactory.f_OPENGL)) {
            if ((l_originalImage.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_originalImage)
                l_originalImage2 := SwtOpenGLESImageBridge.getBitmapImage_1(l_openGLESImage)
            }
        }
        l_image := JNull
        if (l_originalImage2.isMutable_0()) {
            l_originalMutableImage := l_originalImage2
            l_image := SwtMutableImage().jinit_SwtMutableImage_1(SwtDeviceComponent.createImage_1(l_originalMutableImage.f_image.getImageData_0()))
        } else {
            l_originalImmutableImage := l_originalImage2
            l_image := SwtMutableImage().jinit_SwtMutableImage_1(SwtDeviceComponent.createImage_1(l_originalImmutableImage.f_image.getImageData_0()))
        }
        l_image := SwtOpenGLESImageBridge.addImage_2(this.f_openGLUtil, l_image)
        return l_image
    }
    createImageWH_4(l_originalImage, l_width, l_height, l_mutable) {
        l_originalImage2 := l_originalImage
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_originalImage
        }
        if (this.f_features.isFeature_1(this.f_openGLFeatureFactory.f_OPENGL)) {
            if (SwtOpenGLESImageBridge.isCustomScaling_2(this.f_openGLESImageExclusionUtil, l_originalImage)) {
                return this.createImage2_4(l_originalImage, l_width, l_height, l_mutable)
            }
            if ((l_originalImage.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_originalImage)
                l_originalImage2 := SwtOpenGLESImageBridge.getBitmapImage_1(l_openGLESImage)
            }
        }
        l_image := JNull
        if ((l_originalImage2.isMutable_0() && l_mutable)) {
            l_originalMutableImage := l_originalImage2
            if ((l_originalMutableImage.getImage_0() != JNull)) {
                l_imageData2 := l_originalMutableImage.f_image.getImageData_0()
                l_imageData := l_imageData2.scaledTo_2(l_width, l_height)
                l_image := SwtMutableImage().jinit_SwtMutableImage_1(SwtDeviceComponent.createImage_1(l_imageData))
            } else {
                l_image := SwtMutableImage().jinit_SwtMutableImage_2(l_originalMutableImage.getName_0(), PostLoadSwtMutableImageProcessor().jinit_PostLoadSwtMutableImageProcessor_1(l_originalMutableImage))
            }
        } else {
            l_originalImmutableImage := l_originalImage2
            if ((l_originalImmutableImage.getImage_0() != JNull)) {
                l_imageData2 := l_originalImmutableImage.f_image.getImageData_0()
                if (((l_width > 0) && (l_height > 0))) {
                    l_imageData := l_imageData2.scaledTo_2(l_width, l_height)
                    l_image := SwtImmutableImage().jinit_SwtImmutableImage_2(l_originalImage.getName_0(), SwtDeviceComponent.createImage_1(l_imageData))
                } else {
                    this.f_logUtil.putF_3(this.f_UNABLE, this, this.f_commonStrings.f_CONSTRUCTOR)
                    l_image := SwtImmutableImage().jinit_SwtImmutableImage_2(l_originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(l_originalImmutableImage))
                }
            } else {
                l_image := SwtImmutableImage().jinit_SwtImmutableImage_2(l_originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(l_originalImmutableImage))
            }
        }
        l_image := SwtOpenGLESImageBridge.addImage_2(this.f_openGLUtil, l_image)
        return l_image
    }
    createImage2_4(l_originalImage, l_width, l_height, l_mutable) {
        l_originalImage2 := l_originalImage
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_originalImage
        }
        l_image := JNull
        if (this.f_features.isFeature_1(this.f_openGLFeatureFactory.f_OPENGL)) {
            l_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
            if ((l_originalImage.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_originalImage)
                l_openGLESImageProperties := l_openGLESImage.f_openGLESImageProperties
                l_openGLWidth := l_openGLESImage.f_openGLBitmap.getWidth_0()
                l_openGLHeight := l_openGLESImage.f_openGLBitmap.getHeight_0()
                l_openGLESImageProperties.f_scaleX2 := (JR.f32(JR.fdiv((JR.f32(l_width)), JR.f32(l_openGLWidth))))
                l_openGLESImageProperties.f_scaleX := l_openGLESImageProperties.f_scaleX2
                l_openGLESImageProperties.f_scaleY2 := (JR.f32(JR.fdiv((JR.f32(l_height)), JR.f32(l_openGLHeight))))
                l_openGLESImageProperties.f_scaleY := l_openGLESImageProperties.f_scaleY2
                l_openGLESImageProperties.f_scaleX := JR.f32(l_openGLESImageProperties.f_scaleX * JR.f32(0.75))
                l_openGLESImageProperties.f_scaleY := JR.f32(l_openGLESImageProperties.f_scaleY * JR.f32(0.75))
                if ((Mod(l_originalImage.getHeight_0(), 2) != 0)) {
                    l_openGLESImageProperties.f_scaleX2 := JR.f32(l_openGLESImageProperties.f_scaleX2 + JR.f32(JR.fdiv(JR.f32(1.0), JR.f32(l_openGLWidth))))
                    l_openGLESImageProperties.f_scaleY2 := JR.f32(l_openGLESImageProperties.f_scaleY2 + JR.f32(JR.fdiv(JR.f32(1.0), JR.f32(l_openGLHeight))))
                }
                l_image := SwtOpenGLESImageBridge.asImage_1(l_openGLESImage)
            } else {
                l_image := l_originalImage
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(SwtOpenGLESImageBridge.addImage_2(this.f_openGLUtil, l_image))
                l_openGLESImageProperties := l_openGLESImage.f_openGLESImageProperties
                l_openGLESImageProperties.f_scaleX2 := (JR.f32(JR.fdiv((JR.f32(l_width)), JR.f32(l_openGLESImage.getWidth_0()))))
                l_openGLESImageProperties.f_scaleX := l_openGLESImageProperties.f_scaleX2
                l_openGLESImageProperties.f_scaleY2 := (JR.f32(JR.fdiv((JR.f32(l_height)), JR.f32(l_openGLESImage.getHeight_0()))))
                l_openGLESImageProperties.f_scaleY := l_openGLESImageProperties.f_scaleY2
                if (l_image.getName_0().startsWith_1(this.f_INFORMATION)) {
                    l_openGLESImage.f_openGLESImageTranslate := OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate_0()
                    l_openGLESDeviceImageTranslate := l_openGLESImage.f_openGLESImageTranslate
                    l_openGLESDeviceImageTranslate.f_translateX := JR.f32(JR.fdiv(JR.f32(JR.fdiv(JR.f32(l_displayInfoSingleton.getLastWidth_0()), JR.f32(1.4))), l_openGLESImageProperties.f_scaleX))
                    l_openGLESDeviceImageTranslate.f_translateY := JR.f32(JR.fdiv(JR.f32(JR.idiv(l_displayInfoSingleton.getLastHeight_0(), 4)), l_openGLESImageProperties.f_scaleY))
                    l_openGLESImageProperties.f_scaleX := JR.f32(l_openGLESImageProperties.f_scaleX * JR.f32(0.25))
                    l_openGLESImageProperties.f_scaleY := JR.f32(l_openGLESImageProperties.f_scaleY * JR.f32(0.25))
                } else {
                    l_openGLESImageProperties.f_scaleX := JR.f32(l_openGLESImageProperties.f_scaleX * JR.f32(0.75))
                    l_openGLESImageProperties.f_scaleY := JR.f32(l_openGLESImageProperties.f_scaleY * JR.f32(0.75))
                    if (l_image.getName_0().startsWith_1(this.f_LEADERBOARD)) {
                        l_openGLESImage.f_openGLESImageTranslate := OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate_0()
                        l_openGLESDeviceImageTranslate := l_openGLESImage.f_openGLESImageTranslate
                        l_openGLESDeviceImageTranslate.f_translateX := JR.f32(JR.fdiv(JR.f32(JR.idiv(JR.i32(-(l_displayInfoSingleton.getLastWidth_0())), 40)), l_openGLESImageProperties.f_scaleX))
                    }
                    if (l_image.getName_0().startsWith_1(this.f_LEADERBOARD)) {
                    } else {
                        l_openGLESImageProperties.f_scaleX := JR.f32(1.0)
                        l_openGLESImageProperties.f_scaleY := JR.f32(1.0)
                    }
                }
                l_image := SwtOpenGLESImageBridge.asImage_1(l_openGLESImage)
            }
        } else {
            if ((l_originalImage2.isMutable_0() && l_mutable)) {
                l_originalMutableImage := l_originalImage2
                if ((l_originalMutableImage.getImage_0() != JNull)) {
                    l_imageData2 := l_originalMutableImage.f_image.getImageData_0()
                    l_imageData := l_imageData2.scaledTo_2(l_width, l_height)
                    l_image := SwtMutableImage().jinit_SwtMutableImage_1(SwtDeviceComponent.createImage_1(l_imageData))
                } else {
                    l_image := SwtMutableImage().jinit_SwtMutableImage_2(l_originalMutableImage.getName_0(), PostLoadSwtMutableImageProcessor().jinit_PostLoadSwtMutableImageProcessor_1(l_originalMutableImage))
                }
            } else {
                l_originalImmutableImage := l_originalImage2
                if ((l_originalImmutableImage.getImage_0() != JNull)) {
                    l_imageData2 := l_originalImmutableImage.f_image.getImageData_0()
                    l_imageData := l_imageData2.scaledTo_2(l_width, l_height)
                    l_image := SwtImmutableImage().jinit_SwtImmutableImage_2(l_originalImage.getName_0(), SwtDeviceComponent.createImage_1(l_imageData))
                } else {
                    l_image := SwtImmutableImage().jinit_SwtImmutableImage_2(l_originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor().jinit_PostLoadSwtImmutableImageProcessor_1(l_originalImmutableImage))
                }
            }
            l_image := SwtOpenGLESImageBridge.addImage_2(this.f_openGLUtil, l_image)
        }
        return l_image
    }
    createImageScale_3(l_originalImage, l_canvasScale, l_resize) {
        if ((!this.f_features.isFeature_1(this.f_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION))) {
            this.f_logUtil.putF_3(this.f_NO_COPY, this, this.f_commonStrings.f_CONSTRUCTOR)
            return l_originalImage
        }
        l_newWidth := JR.d2i((JR.f32(JR.f32(l_originalImage.getWidth_0()) * l_canvasScale)))
        l_newHeight := JR.d2i((JR.f32(JR.f32(l_originalImage.getHeight_0()) * l_canvasScale)))
        if (l_resize) {
            if ((l_newWidth < l_newHeight)) {
                l_newWidth := l_newHeight
            }
            if ((l_newHeight < l_newWidth)) {
                l_newHeight := l_newWidth
            }
        }
        l_image := this.createImageWH_4(l_originalImage, l_newWidth, l_newHeight, true)
        if (l_image.isMutable_0()) {
            l_originalImageData := (l_originalImage.getImage_0()).getImageData_0()
            l_mutableImage2 := l_image
            l_halfWidthDelta := JR.idiv((JR.i32(l_newWidth - l_originalImage.getWidth_0())), 2)
            l_halfHeightDelta := JR.idiv((JR.i32(l_newHeight - l_originalImage.getHeight_0())), 2)
            l_originalPixelArray := JR.newArray(JR.i32(l_originalImage.getWidth_0() * l_originalImage.getHeight_0()), 0)
            l_newPixelArray := JR.newArray(JR.i32(l_image.getWidth_0() * l_image.getHeight_0()), 0)
            l_width := l_originalImage.getWidth_0()
            l_height := l_originalImage.getHeight_0()
            l_i := 0
            jforN91558 := true
            while ((jforN91558 ? (jforN91558 := false, true) : (l_i++, true)) && ((l_i < l_height))) {
                l_originalImageData.getPixels_5(0, l_i, l_width, l_originalPixelArray, (JR.i32(l_i * l_width)))
            }
            l_index := l_halfWidthDelta
            jforN91708 := true
            while ((jforN91708 ? (jforN91708 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
                l_index2 := l_halfHeightDelta
                jforN91716 := true
                while ((jforN91716 ? (jforN91716 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                    l_newPixelArray[JR.i32(l_index + (JR.i32(l_index2 * l_width))) + 1] := l_originalPixelArray[JR.i32((JR.i32(l_index - l_halfWidthDelta)) + (JR.i32((JR.i32(l_index2 - l_halfHeightDelta)) * l_width))) + 1]
                }
            }
            (l_mutableImage2.getImage_0()).getImageData_0().setPixels_5(0, 0, l_image.getWidth_0(), l_newPixelArray, 0)
            return l_image
        } else {
            l_originalImmutableImage := l_image
            l_originalImageData := (l_originalImage.getImage_0()).getImageData_0()
            l_halfWidthDelta := JR.idiv((JR.i32(l_newWidth - l_originalImage.getWidth_0())), 2)
            l_halfHeightDelta := JR.idiv((JR.i32(l_newHeight - l_originalImage.getHeight_0())), 2)
            l_originalPixelArray := JR.newArray(JR.i32(l_originalImage.getWidth_0() * l_originalImage.getHeight_0()), 0)
            l_newPixelArray := JR.newArray(JR.i32(l_image.getWidth_0() * l_image.getHeight_0()), 0)
            l_width := l_originalImage.getWidth_0()
            l_height := l_originalImage.getHeight_0()
            l_i := 0
            jforN90404 := true
            while ((jforN90404 ? (jforN90404 := false, true) : (l_i++, true)) && ((l_i < l_height))) {
                l_originalImageData.getPixels_5(0, l_i, l_width, l_originalPixelArray, (JR.i32(l_i * l_width)))
            }
            l_index := l_halfWidthDelta
            jforN90554 := true
            while ((jforN90554 ? (jforN90554 := false, true) : (l_index++, true)) && ((l_index < l_width))) {
                l_index2 := l_halfHeightDelta
                jforN90562 := true
                while ((jforN90562 ? (jforN90562 := false, true) : (l_index2++, true)) && ((l_index2 < l_height))) {
                    l_newPixelArray[JR.i32(l_index + (JR.i32(l_index2 * l_width))) + 1] := l_originalPixelArray[JR.i32((JR.i32(l_index - l_halfWidthDelta)) + (JR.i32((JR.i32(l_index2 - l_halfHeightDelta)) * l_width))) + 1]
                }
            }
            (l_originalImmutableImage.getImage_0()).getImageData_0().setPixels_5(0, 0, l_image.getWidth_0(), l_newPixelArray, 0)
            return l_image
        }
    }
}


