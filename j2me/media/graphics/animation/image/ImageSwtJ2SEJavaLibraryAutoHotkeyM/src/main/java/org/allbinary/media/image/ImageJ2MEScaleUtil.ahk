; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageJ2MEScaleUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageJ2MEScaleUtil")
            return
        ImageJ2MEScaleUtil.f_instance := ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil_0()
    }

    initFields_ImageJ2MEScaleUtil() {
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
        l_scaledImage := ImageCopyUtil.getInstance_0().createImageWH_4(l_image, l_width, l_height, true)
        return l_scaledImage
    }
}


