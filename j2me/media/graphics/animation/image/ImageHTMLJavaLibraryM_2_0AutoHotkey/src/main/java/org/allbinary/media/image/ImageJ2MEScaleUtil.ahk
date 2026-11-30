; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageJ2MEScaleUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageJ2MEScaleUtil")
            return
        ImageJ2MEScaleUtil.f_instance := ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil_0()
    }

    initFields_ImageJ2MEScaleUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImageJ2MEScaleUtil.f_instance
    }
    jinit_ImageJ2MEScaleUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageJ2MEScaleUtil()
        return this
    }
    scaleArray_3(l_images, l_width, l_height) {
        l_scaledImages := JR.newArray(l_images.Length, JNull)
        l_index := l_images.Length
        while ((((--l_index) >= 0))) {
            l_scaledImages[l_index + 1] := this.scale_3(l_images[l_index + 1], l_width, l_height)
        }
        return l_scaledImages
    }
    scale_3(l_image, l_width, l_height) {
        l_originalPlayNImage := JNull
        if (l_image.isMutable_0()) {
            l_originalHTMLImage := l_image
            l_originalPlayNImage := l_originalHTMLImage.getImage_0()
        } else {
            l_originalHTMLImage := l_image
            l_originalPlayNImage := l_originalHTMLImage.getImage_0()
        }
        l_scaledImage := Image.createImageWH_2(l_width, l_height)
        l_htmlImage := l_scaledImage
        l_scaledPlayNImage := l_htmlImage.getImage_0()
        l_canvas := (PlayN.getInstance_0().graphics_0()).get_1(l_scaledPlayNImage)
        l_canvas.drawScale_9(l_originalPlayNImage, 0, 0, l_scaledImage.getWidth_0(), l_scaledImage.getHeight_0(), 0, 0, l_image.getWidth_0(), l_image.getHeight_0())
        return l_scaledImage
    }
}


