; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    f_imageJ2SERotationUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
        this.f_imageJ2SERotationUtil := ImageJ2SERotationUtil.getInstance_0()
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
        if (l_image.isMutable_0()) {
            l_j2seImage := l_image
            l_newBufferedImage := l_j2seImage.getImage_0()
            l_originalAwtImage := JNull
            if (l_originalImage.isMutable_0()) {
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage.getImage_0()
            } else {
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage.getImage_0()
            }
            this.f_imageJ2SERotationUtil.rotateImage_3(l_originalAwtImage, l_newBufferedImage, l_totalAngle)
        } else {
            PreLogUtil.putOE_4("Not Mutable", this, "getRotatedImage", Exception().jinit_Exception_0())
        }
    }
    createRotatedImage_2(l_originalImage, l_rotationInDegrees) {
        l_image := ImageCreationUtil.getInstance_0().createImageWH_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
        if (l_image.isMutable_0()) {
            l_originalAwtImage := JNull
            if (l_originalImage.isMutable_0()) {
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage.getImage_0()
            } else {
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage.getImage_0()
            }
            l_j2seImage := l_image
            l_newBufferedImage := l_j2seImage.getImage_0()
            l_bufferedImage := this.f_imageJ2SERotationUtil.createRotatedImage_3(l_originalAwtImage, l_newBufferedImage, l_rotationInDegrees)
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
}


