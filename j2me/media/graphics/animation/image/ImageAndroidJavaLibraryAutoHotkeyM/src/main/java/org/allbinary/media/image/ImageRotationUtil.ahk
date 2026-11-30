; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageRotationUtil extends JObject {
    f_matrix := JNull
    f_anchor := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageRotationUtil")
            return
        ImageRotationUtil.f_instance := ImageRotationUtil().jinit_ImageRotationUtil_0()
    }

    initFields_ImageRotationUtil() {
        this.f_matrix := Matrix().jinit_Matrix_0()
        this.f_anchor := Anchor.f_TOP_LEFT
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
        l_image := ImageCreationUtil.getInstance_0().createImageWH_2(l_originalImage.getWidth_0(), l_originalImage.getHeight_0())
        if (l_image.isMutable_0()) {
            l_bitmap := (l_image).getBitmap_0()
            l_width := l_bitmap.getWidth_0()
            l_height := l_bitmap.getHeight_0()
            this.f_matrix.setRotate_3(JR.f32(l_rotationInDegrees), JR.f32(((l_width >> ((1) & 31)))), JR.f32(((l_height >> ((1) & 31)))))
            l_canvas := (l_image).getCanvas_0()
            l_canvas.concat_1(this.f_matrix)
            l_image.getGraphics_0().drawImage_4(l_originalImage, 0, 0, this.f_anchor)
            return l_image
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Not Mutable"))
        }
    }
}


