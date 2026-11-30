; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
    }
    static getInstance_0() {
        return ImageRotationUtil.f_instance
    }
    jinit_ImageRotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageRotationUtil()
        return this
    }
    createRotatedImage_2(l_originalImage, l_rotationInDegrees) {
        l_image := ImageCreationUtil.getInstance_0().getInstance_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
        if (l_image.isMutable_0()) {
            l_originalPlayNImage := JNull
            if (l_originalImage.isMutable_0()) {
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage.getImage_0()
            } else {
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage.getImage_0()
            }
            l_htmlImage := l_image
            l_canvasImage := l_htmlImage.getImage_0()
            l_canvasSurface := l_htmlImage.getCanvasSurface_1(l_canvasImage)
            l_canvasSurface.translate_2(JR.div(l_originalPlayNImage.width_0(), 2), JR.div(l_originalPlayNImage.height_0(), 2))
            l_canvasSurface.rotate_1(JR.f32(Math.toRadians_1(l_rotationInDegrees)))
            l_canvasSurface.drawImage_3(l_originalPlayNImage, JR.div((-(l_originalPlayNImage.width_0())), 2), JR.div((-(l_originalPlayNImage.height_0())), 2))
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
}


