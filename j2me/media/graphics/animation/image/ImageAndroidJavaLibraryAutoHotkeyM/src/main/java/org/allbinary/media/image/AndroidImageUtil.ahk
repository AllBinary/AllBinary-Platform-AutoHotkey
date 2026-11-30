; Generated Code Do Not Modify
; package org.allbinary.media.image

class AndroidImageUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidImageUtil")
            return
        AndroidImageUtil.f_instance := AndroidImageUtil().jinit_AndroidImageUtil_0()
    }

    initFields_AndroidImageUtil() {
    }

    jinit_AndroidImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidImageUtil()
        return this
    }
    static getInstance_0() {
        return AndroidImageUtil.f_instance
    }
    paintBitmap_3(l_bitmap, l_originalBitmap, l_paint) {
        l_bitmap.eraseColor_1(Color.f_TRANSPARENT)
        l_canvas := Canvas().jinit_Canvas_0()
        l_canvas.setBitmap_1(l_bitmap)
        l_canvas.drawBitmap_4(l_originalBitmap, JR.f32(0.0), JR.f32(0.0), l_paint)
    }
    paint_3(l_image, l_originalImage, l_paint) {
        l_androidImage := l_image
        l_androidImage.getBitmap_0().eraseColor_1(Color.f_TRANSPARENT)
        l_canvas := l_androidImage.getCanvas_0()
        l_originalAndroidImage := l_originalImage
        l_canvas.drawBitmap_4(l_originalAndroidImage.getBitmap_0(), JR.f32(0.0), JR.f32(0.0), l_paint)
    }
    rotate_4(l_image, l_originalImage, l_matrix, l_paint) {
        l_androidImage := l_image
        l_androidImage.getBitmap_0().eraseColor_1(Color.f_TRANSPARENT)
        l_canvas := l_androidImage.getCanvas_0()
        l_canvas.concat_1(l_matrix)
        l_originalAndroidImage := l_originalImage
        l_canvas.drawBitmap_4(l_originalAndroidImage.getBitmap_0(), JR.f32(0.0), JR.f32(0.0), l_paint)
    }
}


