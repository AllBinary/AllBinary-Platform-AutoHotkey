; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    f_imageSwtRotationUtil := JNull
    f_features := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
        this.f_imageSwtRotationUtil := ImageSwtRotationUtil.getInstance_0()
        this.f_features := Features.getInstance_0()
    }
    static getInstance_0() {
        return ImageRotationUtil.f_instance
    }
    jinit_ImageRotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageRotationUtil()
        return this
    }
    rotateImage_3(l_originalImage, l_image, l_totalAngle) {
        l_originalImage2 := l_originalImage
        if (this.f_features.isFeature_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)) {
            if ((l_image.getType_0() >= OpenGLESImage.f_TYPE)) {
                l_openGLESImage := SwtOpenGLESImageBridge.getOpenGLESImage_1(l_image)
                l_openGLESImage.f_openGLESImageProperties.f_angle := l_totalAngle
                return
            } else {
                PreLogUtil.put_3(((("OpenGL but image is: " . JR.str(l_image)) . " type: ") . JR.str(l_image.getType_0())), this, "rotateImage")
            }
        }
        l_originalSwtImage := (l_originalImage2.getImage_0())
        l_gc := JNull
        l_copySwtImage := JNull
        if (l_image.isMutable_0()) {
            l_swtImage := l_image
            l_copySwtImage := l_swtImage.getImage_0()
            l_gc := l_swtImage.getGc_0()
            this.f_imageSwtRotationUtil.rotateImage_4(l_originalSwtImage, l_copySwtImage, l_gc, l_totalAngle)
        } else {
            PreLogUtil.put_3(("No rotation for: " . l_image.toString_0()), this, "rotateImage")
        }
    }
    createRotatedImage_2(l_originalImage, l_rotationInDegrees) {
        return l_originalImage
    }
}


