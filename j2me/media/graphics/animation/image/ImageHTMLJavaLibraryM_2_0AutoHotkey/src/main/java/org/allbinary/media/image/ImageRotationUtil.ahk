; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    f_playnUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
        this.f_playnUtil := HTMLPlaynUtil.getInstance_0()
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
            l_htmlImage := l_image
            l_canvasImage := l_htmlImage.getImage_0()
            l_canvas := this.f_playnUtil.getCanvas_1(l_canvasImage)
            l_canvas.save_0()
            l_canvas.clear_0()
            l_canvas.translate_2(JR.idiv(l_originalImage.getWidth_0(), 2), JR.idiv(l_originalImage.getHeight_0(), 2))
            l_image2 := this.rotateImageCanvasSurface_4(l_originalImage, l_image, l_canvas, l_totalAngle)
            this.drawImage_3(l_originalImage, l_image, l_canvas)
            l_canvas.restore_0()
            return l_image2
        } else {
            return JNull
        }
    }
    rotateImageCanvasSurfaceClear_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle) {
        if (l_image.isMutable_0()) {
            l_canvasSurface.translate_2(JR.idiv(JR.i32(-(l_originalImage.getWidth_0())), 2), JR.idiv(JR.i32(-(l_originalImage.getHeight_0())), 2))
            l_canvasSurface.clear_0()
            l_canvasSurface.translate_2(JR.idiv(l_originalImage.getWidth_0(), 2), JR.idiv(l_originalImage.getHeight_0(), 2))
            return this.rotateImageCanvasSurface_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle)
        } else {
            return JNull
        }
    }
    rotateImageCanvasSurface_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle) {
        if (l_image.isMutable_0()) {
            l_canvasSurface.rotate_1(JR.f32(Math.toRadians_1(l_totalAngle)))
            return l_image
        } else {
            return JNull
        }
    }
    drawImage_3(l_originalImage, l_image, l_canvasSurface) {
        l_originalPlayNImage := JNull
        if (l_originalImage.isMutable_0()) {
            l_originalHTMLImage := l_originalImage
            l_originalPlayNImage := l_originalHTMLImage.getImage_0()
        } else {
            l_originalHTMLImage := l_originalImage
            l_originalPlayNImage := l_originalHTMLImage.getImage_0()
        }
        l_canvasSurface.draw_3(l_originalPlayNImage, JR.idiv(JR.i32(-(l_originalImage.getWidth_0())), 2), JR.idiv(JR.i32(-(l_originalImage.getHeight_0())), 2))
    }
    createRotatedImage_2(l_originalImage, l_rotationInDegrees) {
        l_image := ImageCreationUtil.getInstance_0().createImageWH_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
        l_rotatedImage := this.rotateImage_3(l_originalImage, l_image, l_rotationInDegrees)
        if ((l_rotatedImage == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
        return l_rotatedImage
    }
}


