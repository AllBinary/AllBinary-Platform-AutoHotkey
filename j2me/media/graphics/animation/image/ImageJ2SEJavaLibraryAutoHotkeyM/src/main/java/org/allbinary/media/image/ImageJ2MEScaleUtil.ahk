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
        l_sourceWidth := l_image.getWidth_0()
        l_sourceHeight := l_image.getHeight_0()
        l_originalData := JR.newArray(JR.i32(l_image.getWidth_0() * l_image.getHeight_0()), 0)
        l_image.getRGB_7(l_originalData, 0, l_image.getWidth_0(), 0, 0, l_image.getWidth_0(), l_image.getHeight_0())
        l_scaledData := JR.newArray(JR.i32(l_width * l_height), 0)
        l_heightRatioFactor := JR.idiv((JR.i32(8 * l_sourceHeight)), l_height)
        l_widthRatioFactor := JR.idiv((JR.i32(8 * l_sourceWidth)), l_width)
        l_scaledIndex := JR.i32(l_scaledData.Length - 1)
        l_dx := 0
        l_dy := 0
        l_index := l_height
        while ((((--l_index) >= 0))) {
            l_dy := ((JR.i32(l_index * l_heightRatioFactor)) >> ((3) & 31))
            l_index2 := l_width
            while ((((--l_index2) >= 0))) {
                l_dx := ((JR.i32(l_index2 * l_widthRatioFactor)) >> ((3) & 31))
                l_scaledData[(l_scaledIndex--) + 1] := l_originalData[JR.i32((JR.i32(l_sourceWidth * l_dy)) + l_dx) + 1]
            }
        }
        l_scaledImage := Image.createRGBImage_4(l_scaledData, l_width, l_height, true)
        return l_scaledImage
    }
}


